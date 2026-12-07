#!/bin/sh
# Weekly backups into ~/Documents/Backups. launchd runs this at login and every 6h;
# it skips any backup that already ran in the last 7 days.
set -e
BACKUPS=~/Documents/Backups
TODAY=$(date +%F)
mkdir -p "$BACKUPS/Obsidian"

if [ -z "$(find "$BACKUPS/Obsidian" -name '*.zip' -mtime -7)" ]; then
  cd ~/Library/Mobile\ Documents/iCloud~md~obsidian/Documents
  # -X skips macOS extra attributes (no __MACOSX entries)
  zip -rqX "$BACKUPS/Obsidian/$TODAY.zip" thomasvn-obsidian-vault -x '*.DS_Store'
  echo "$(date): saved $BACKUPS/Obsidian/$TODAY.zip"
else
  echo "$(date): Obsidian backed up in last 7 days, skipping"
fi
