From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build timestamp leaks into ISO installation images
Date: Tue, 03 Dec 2019 22:33:24 +0000
Message-ID: <74944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74944
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When creating NixOS installation ISO's, the build time leaks into the generated ISO, making the resulting ISO nondeterministic.

**To Reproduce**
Steps to reproduce the behavior:
1. Build the iso: `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux`
2. Mount it: `mount /path/to/iso/x.iso /mnt -o loop`
3. Check the date on `/boot/grub` and `/EFI/boot`

**Expected behavior**
have the 01-01-1970 timestamp on all files

**Additional context**
The paths with the build timestamp are directories. I suspect xorriso creates the `/boot/grub` path when adding the `/boot/grub/loopback.cfg`. `loopback.cfg` has the correct timestamp, but xorriso doesn't use the right timestamp for the intermediate directories. Likely there is a xorriso flag to achieve this, or we can teach xorriso to honour `SOURCE_DATE_EPOCH`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74944
