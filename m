From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gparted reports incorrect partition schemes when zfs is present
Date: Sat, 15 Apr 2017 00:20:01 +0000
Message-ID: <24912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24912
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Gparted is reporting some zfs partitions, on gpt, as occupying the entire device, when they are not.

### Steps to reproduce
Create a gpt device on disk
put some partitions (on my case, swap, one ntfs and two zfs, and a grub boot volume)
open gparted, it shows the entire disk with one of the zfs volumes.

## Technical details

* System: NixOS 17.03
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.914.a00c4aea5f"

Obs: probably is something related to libparted, but this is the default version of gparted for 17.03, so I'm reporting here to give an opportunity of some downgrade

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24912
