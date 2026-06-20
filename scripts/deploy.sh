#!/usr/bin/env bash
set -euo pipefail

SRC="/opt/solanaintel/src/"
DEST="/var/www/solanaintel/"

echo "Deploying SolanaIntel..."
sudo rsync -av --delete "$SRC" "$DEST"
sudo nginx -t
sudo systemctl reload nginx
echo "Done."
