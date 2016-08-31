From: "AlexanderKoshkarov" <AlexanderKoshkarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot render: echo "\ue0b0 \ue0a0"
Date: Wed, 31 Aug 2016 18:18:23 +0000
Message-ID: <18167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18167
X-GitHub-Login: AlexanderKoshkarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

 after installing powerline-fonts, I put in terminal:
$ echo "\ue0b0 \u00b1 \ue0a0 \u27a6 \u2718 \u26a1 \u2699"
And I can render everything except "\ue0b0 \ue0a0"
## relevant part of /etc/nixos/configuration.nix

fonts = {
enableFontDir = true;
enableGhostscriptFonts = true;
fonts = with pkgs; [
corefonts
inconsolata
ubuntu_font_family
unifont
terminus_font
powerline-fonts
];
};
## Technical details
- System: NixOS: 16.03.1242.c5cbda2 (Emu)
- Nix version: 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18167
