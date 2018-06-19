From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use F2FS instead of ext4 in SD card images
Date: Tue, 19 Jun 2018 14:31:42 +0000
Message-ID: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In SD card images, currently ext4 is used as root filesystem. This is inefficient, since ext4's journaling wears down SD card, and ext4 wasn't developed for flash usage.

I propose to use F2FS as default filesystem in SD card images, once #42183 gets accepted into master.

The pull request itself is about live resizing of F2FS images. Once it is possible, we could easily switch ext4 for f2fs.

## Affected modules
* [make-ext4-fs.nix][] - will be the base for creation of `make-f2fs.nix` module which will create an f2fs partition instead of ext4 one
* [sd-image.nix][] - will need to use `make-f2fs.nix` instead of `make-ext4-fs.nix`

## Possible issues
[make-ext4-fs.nix][] uses an ext4-specific tool `debugfs`, which doesn't have an alternative for f2fs. That means we're forced to mount a filesystem. This can probably affect reproducible builds.

[make-ext4-fs.nix]: /NixOS/nixpkgs/blob/master/nixos/lib/make-ext4-fs.nix
[sd-image.nix]: /NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42242
