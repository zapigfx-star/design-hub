#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# Design Hub – Setup script
# Vytvoří GitHub repo, pushne kód a propojí s Vercel
# ═══════════════════════════════════════════════════════════════

set -e
cd "$(dirname "$0")"

echo ""
echo "🎨 Design Hub – Setup"
echo "═══════════════════════════════════════"
echo ""

# 1. Git init
echo "📦 Inicializuji Git repo..."
rm -rf .git
git init -b main
git add -A
git commit -m "Initial commit: Design Hub – task management pro grafiky"
echo "✅ Git repo vytvořeno"
echo ""

# 2. GitHub – vytvořit repo a pushnout
echo "🐙 Vytvářím GitHub repo..."
if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) není nainstalované."
    echo "   Nainstaluj: brew install gh"
    echo "   Pak spusť tento skript znovu."
    exit 1
fi

gh auth status 2>/dev/null || gh auth login

gh repo create design-hub --public --source=. --remote=origin --push
echo "✅ Pushnuté na GitHub"
echo ""

# 3. Vercel
echo "🚀 Propojuji s Vercel..."
if ! command -v vercel &> /dev/null; then
    echo "   Instaluji Vercel CLI..."
    npm i -g vercel
fi

vercel link --yes
vercel --prod --yes
echo ""
echo "═══════════════════════════════════════"
echo "🎉 Hotovo! Design Hub je live na Vercelu."
echo "   Každý push na GitHub = automatický deploy."
echo "═══════════════════════════════════════"
