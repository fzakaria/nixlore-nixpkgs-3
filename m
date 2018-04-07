From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-generate-config` generates duplicate `boot.initrd.luks.devices...` entries which causes installation to fail
Date: Sat, 07 Apr 2018 17:36:39 +0000
Message-ID: <38564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38564
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-generate-config` generates duplicate `boot.initrd.luks.devices...` entries in `hardware-configuration.nix` if a LUKS-encrypted Btrfs partition contains multiple subvolumes.

### Steps to reproduce

1. Encrypt a partition using LUKS and create a Btrfs filesystem, as [described](https://nixos.org/nixos/manual/index.html#sec-luks-file-systems) in the manual.

2. Create two Btrfs subvolumes in the Btrfs filesystem, named `root` and `home`, and mount them as `/mnt` and `/mnt/home`, respectively.

3. Run `nixos-generate-config --root /mnt` and inspect `/mnt/etc/nixos/hardware-configuration.nix`. There should be two identical entries which set `boot.initrd.luks.devices."crypted".device`.

4. Run `nixos-install`. It should complain that `boot.initrd.luks.devices."crypted".device` is set multiple times and abort installation.

## Workaround

Edit `/mnt/etc/nixos/hardware-configuration.nix` and remove duplicate entries.

## Technical details

Graphical live CD, 64-bit Intel/AMD

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38564
