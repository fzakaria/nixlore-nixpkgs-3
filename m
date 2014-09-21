From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add cryptodisk support for Grub
Date: Sun, 21 Sep 2014 18:50:41 +0000
Message-ID: <4193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4193
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds support for having Grub unlock encrypted partitions. This enables `/boot` to reside in i.e. a LUKS container, so that a real full-disk encryption setup is possible.

It is only necessary to call `grub-install` with `GRUB_ENABLE_CRYPTODISK=y` in the environment for this to work. Grub should detect the crypto container and only install successfully if the machine can boot.

I have tested this in an extreme environment: `/boot` on btrfs root partition in LVM in LUKS with an GPT partition table. Boots perfectly with `boot.loader.grub.enableCryptodisk = true` and no custom `boot.loader.grub.extraConfig`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4193
base-commit: 3e6346ab856116df30c1f213860c949d064e7534
