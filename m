From: "erlandsona" <erlandsona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configure Global Cursor Theme - Breeze, Paper, etc...
Date: Sat, 11 Feb 2017 04:03:35 +0000
Message-ID: <22652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22652
X-GitHub-Login: erlandsona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On Arch Linux an index.theme file can be placed under /usr/share/icons/default/ which declares a simple Inherits line for configuring what the default cursor theme is. See https://wiki.archlinux.org/index.php/Cursor_themes

I'm trying to learn how to safely make a similar modification / configuration / derivation with Nix, so that I can experiment with cursor themes that behave consistently across the login manager and other applications.

### Steps to reproduce
So far I've used lxappearance to quickly toggle between themes I've installed with environment.systemPackages and then created symlinks from /run/current-system/sw/share/icons/Breeze (for example)  to my ~/.icons directory.

This is a local solution that only works post login and feels very brittle.


## Technical details

* System: NixOS: 16.09.1623.74f24c7 (Flounder)
* Kernel: Musnix: kernel.packages = pkgs.linuxPackages_4_8_rt
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1623.74f24c7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22652
