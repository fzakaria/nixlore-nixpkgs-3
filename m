From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] sd-image: FAT free /boot
Date: Sun, 02 Jun 2019 03:08:29 +0000
Message-ID: <62462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62462
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change

#### A. Booting from ext4

*Fixes #51924*

This fixes one annoyance and allows recovering a bit of space.

The annoyance is that there is about 100MiB free for the generations on the
`/boot` partition in the current state of the SD images. This is not much when
playing around with kernels and this limit is often hit.

By using the FAT32 partition as a "firmware-only" partition for the Raspberry
Pi, we can reduce its size to a minimum required to hold the firmware-esque
bits required for boot. This allows us to cut ~100MiB of space.

#### B. Review "firmware" setup

By treating the FAT32 partition exactly as if it was a firmware bit, we can:

 1. Skip mounting it in the installed system.

This is not entirely *useful*, but this makes it easier to allow bigger firmwares
to be *fused* to the SD image as a user only has to remove the FAT32
partition to gain more space if needed (e.g. with some Rockchip firmwares).

> The initial PR also removed the 8MiB gap and assumed a user would
> remove the FAT32 partition before *fusing* a firmware to the SD image,
> but this is way too inconvenient compared to just dumping the data to
> the right location on the disk. 8MiB is not a significant enough size to
> warrant the headaches.

### Things done

- ☑️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ☑️ NixOS
   - 🔲 other Linux distributions
- 🔲 Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ☑️ Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- ☑️ Tested on hardware
- ☑️ Determined the impact on package closure size (by running ~~`nix path-info -S`~~ `nix path-info -s` before and after)
- 🔲 Assured whether relevant documentation is up to date
- ☑️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Here's the diff of the size of the image; the closure itself doesn't really change more.
```
[samueldr@aarch64:~/nixpkgs]$ nix path-info -s ./fat-free
/nix/store/pl1nvnm7g71j0hvbhjhd9xjxfy3ry7kg-nixos-sd-image-19.09pre130979.gfedcba-aarch64-linux.img      2007622888

[samueldr@aarch64:~/nixpkgs]$ nix path-info -s ./image--nixos-unstable
/nix/store/vlkb2zv9cyw95zhqpfz0cxxg1ibbr77j-nixos-sd-image-19.09pre130979.gfedcba-aarch64-linux.img      2081703144
```
All commits in the series should be independently good and able to build and boot. I verified boot at each step.

This was verified on:

 * Raspberry Pi 3B (the usual sd card boot, firmware from FAT32 partition as-built)
 * Pine A64-LTS (firmware from SPI nor flash, FAT32 partition still on)
 * Orange Pi Zero Plus 2 H5 (FAT32 partition deleted, no partition added, firmware fused as usual with dd)

---

**fusing**: I am using "fusing" as the term for the usual `sudo dd if=u-boot-sunxi-with-spl.bin of=/dev/sdX bs=1024 seek=8` for SoCs that read the firmware off the storage at a specific offset.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62462
base-commit: e6a0514aaf563e4dd079cf82892237b95f54f0e6
