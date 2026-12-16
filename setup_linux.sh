#!/usr/bin/env bash
# Dev setup for Linux Mint: Git, VS Code, Claude Desktop, Claude Code CLI
# Run with:  bash setup-dev.sh
set -e

echo "==> Updating system and installing basics"
sudo apt update
sudo apt install -y git curl wget gpg gnupg ca-certificates

echo "==> Installing VS Code"
# Say yes to adding Microsoft's repo so VS Code updates with the system
echo "code code/add-microsoft-repo boolean true" | sudo debconf-set-selections
wget -O /tmp/code.deb "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64"
sudo apt install -y /tmp/code.deb
rm /tmp/code.deb

echo "==> Installing Claude Desktop (beta)"
sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc \
  https://downloads.claude.ai/claude-desktop/key.asc
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" \
  | sudo tee /etc/apt/sources.list.d/claude-desktop.list
sudo apt update
sudo apt install -y claude-desktop

echo "==> Installing Claude Code (terminal version)"
curl -fsSL https://claude.ai/install.sh | bash

# Fork has no Linux version. Uncomment ONE alternative if you want a Git GUI:
# GitKraken (closest to Fork, free for public repos):
#   wget -O /tmp/gitkraken.deb https://release.gitkraken.com/linux/gitkraken-amd64.deb && sudo apt install -y /tmp/gitkraken.deb
# git-cola (simple, open source):
#   sudo apt install -y git-cola

# echo "==> Git setup (edit name/email)"
# read -rp "Your name for Git commits: " GITNAME
# read -rp "Your email for Git commits: " GITEMAIL
# git config --global user.name "$GITNAME"
# git config --global user.email "$GITEMAIL"
# git config --global init.defaultBranch main

echo ""
echo "Done! Installed:"
git --version
code --version | head -n 1
echo "Launch Claude from the menu (or run: claude-desktop)"
echo "Open a NEW terminal, then run: claude   (for Claude Code CLI)"