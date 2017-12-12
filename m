From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-disk-image: Support creating EFI images
Date: Tue, 12 Dec 2017 22:33:30 +0000
Message-ID: <32618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32618
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds EFI support to make-disk-image. That is, for `imageType == "efi"` the image gets a GPT partition table instead of the usual DOS partition table, and a FAT32 ESP partition is created in addition to the root partition.

With a bunch of butchering of amazon-image.nix in https://github.com/NixOS/nixpkgs/compare/master...dezgeg:aarch64-makediskimage I end up with a booting AArch64 image (using EFI GRUB) that can boot in QEMU. Still need to clean up & split those into it's own files but these changes should be ready for review now.

@copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32618
base-commit: 67e8392383d29c8dd4a7392bef33e0c16ac2297f
