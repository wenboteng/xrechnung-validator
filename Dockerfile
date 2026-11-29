# Stdio MCP server for Glama's build and quality/security scan.
# Runs the published xrechnung-validator-mcp entrypoint, which calls the
# public checkxrechnung.com API. No secrets or API keys are baked in.
# Optional free keys are not read by 0.2.1; do not add them to the image.
FROM node:22-alpine@sha256:1314fb30ec37592d5845e5a160d522c0e680972aa534549940b8d73bde88481a
RUN npm install -g xrechnung-validator-mcp@0.2.1 \
  && npm cache clean --force
USER node
ENTRYPOINT ["xrechnung-validator-mcp"]
