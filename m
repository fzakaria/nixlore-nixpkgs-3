From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmonad.enableContribAndExtras fails with xmonad 0.13 upgrade
Date: Sat, 18 Feb 2017 12:50:20 +0000
Message-ID: <22940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22940
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

services.xserver.windowManager.xmonad.enableContribAndExtras fails with the xmonad 0.13 release since xmonad-extras has a version constraint of < 0.13.

I don't need extras, so an option to xmonad.enableContrib without extras would be enough to fix this for me (xmonad-extra's hasn't had a release since 2015, I don't know how hard it would be to build with the current version)

### Steps to reproduce
set
services.xserver.windowManager.xmonad.enableContribExtras = true;

attempt to rebuild, get an error like:
...
Configuring xmonad-extras-0.12.1...
Setup: Encountered missing dependencies:
base <3,
hint >=0.3.3.3 && <0.5,
xmonad >=0.10 && <0.13,
xmonad-contrib >=0.10 && <0.13

## Technical details

* System: NixOS: 17.03pre100896.4450327 (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101267.a9584c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22940
