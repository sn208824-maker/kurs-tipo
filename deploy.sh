#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -z "${GITHUB_TOKEN:-}" ]; then
  echo "GITHUB_TOKEN is not set" >&2
  exit 1
fi
git add -A
if ! git diff --cached --quiet; then
  git commit -m "${1:-Update kurs-tipo site}"
fi
git push "https://x-access-token:${GITHUB_TOKEN}@github.com/sn208824-maker/kurs-tipo.git" main
