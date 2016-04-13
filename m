From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split outputs of gcj are cyclically dependent
Date: Wed, 13 Apr 2016 12:42:44 +0000
Message-ID: <14657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14657
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After `closure-size` merge, `gcj` fails to build. It is a dependency of `pdftk` which is hard to replace…

The only relevant message I see:

`cycle detected in the references of ‘/nix/store/0qld6bfa7ibkbi7biq8mqlxxdhqlj0bn-gcj-4.9.3-lib’`

Fixing apparently requires meddling with multiple-outputs code of `gcc49`, so I am not sure what is the best fix.
### Steps to reproduce

`nix-build '<nixpkgs>' -A gcj`
## Technical details
- System: NixOS-like (hopefully this doesn't matter; NixPkgs everything, Nix with chroot builds enabled)
- Nix version: 1.11.2
- Nixpkgs version: 39ebb01d6e8d19b042fe65d303234d0db27877eb

@vcunat any advice?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14657
