From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Figure out and clean up fsck and auto-resizing options
Date: Thu, 03 May 2018 16:28:08 +0000
Message-ID: <39934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39934
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/grow-partition.nix that resizes partitions, but also https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L301-L312 which attempts to resize filesystems. The logic in the latter also appears to call `fsck` twice on resized filesystems. Regardless, auto-fsck'ing is a bad idea, at least on fresh booted images (like in EC2), where the disk is pristine and doesn't need a check before a resize.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39934
