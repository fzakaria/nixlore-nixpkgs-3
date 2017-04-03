From: "liamwigney" <liamwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to debug "waiting for device to appear".
Date: Mon, 03 Apr 2017 03:37:11 +0000
Message-ID: <24584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24584
X-GitHub-Login: liamwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Just finished installing NixOS and when rebooting "waiting for device to appear" appears on the screen with the uuid of the disk. I thought that it might be due to it not existing but when I boot into the live cd the uuid is there. I've tried several times regenerating the config but it keeps happening.

Weirdly I saw in another issue that the hardwareconfig.nix is supposed to list the disk in the way you mount it but I used the method in the manual ( by-label/nixos) and it still writes it as uuid.

I'm trying to install on a Kaby Lake XPS 13 if that has an impact. I did have to change a setting from RAID to APCI or something to get the disk's visible in Linux.

### Steps to reproduce

Install NixOS and try to boot on late 2016 XPS 13.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
NixOS
* Nix version: (run `nix-env --version`)
Latest I assume
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
Whatever is on the latest

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24584
