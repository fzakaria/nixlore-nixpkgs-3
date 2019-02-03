From: "marvin2k" <marvin2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi3 Aarch64: Inconsistent uboot binary names
Date: Sun, 03 Feb 2019 10:45:45 +0000
Message-ID: <55112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55112
X-GitHub-Login: marvin2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The initial binary of the uboot second level bootloader created by [sd-image-aarch64.nix](https://github.com/NixOS/nixpkgs/blob/448b3c8e8c14eda85f73ec73bb12bf07cb0ac9b6/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix#L47) is named `uboot-rpi3.bin`, while the [uboot-builder.sh](https://github.com/NixOS/nixpkgs/blob/448b3c8e8c14eda85f73ec73bb12bf07cb0ac9b6/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh#L35) will use `uboot-rpi.bin` for subsequent rebuilds. This leaves an unused `uboot-rpi3.bin` in `/boot` after the first rebuild.

Is this intentional?

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.15, NixOS, 18.09.1913.e02b9d79f84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1913.e02b9d79f84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55112
