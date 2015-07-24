From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] ARM SD card image expressions
Date: Fri, 24 Jul 2015 22:00:25 +0000
Message-ID: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series provides nix expressions for building bootable SD card images for ARM systems. These images come in two variants; one for the Raspberry Pi (ARMv6 / RPi 1 only) and one for ARMv7 boards supporting the multiplatform kernel (`multi_v7_defconfig`).

The resulting image can be copied to a SD card with `dd` and is directly bootable by a suitably configured U-Boot. Though depending on the board, some extra steps are required for copying U-Boot itself to the SD card.

Inside the image is a MBR partition table, with a FAT32 /boot and a normal writable EXT4 rootfs. It's possible to directly reuse the SD image's partition layout and "install" NixOS on the same SD card by replacing the default configuration.nix and running `nixos-rebuild`, and actually is the preferred way to use these images. To assist in this installation method, the boot scripts on the image automatically resize the rootfs partition to fit the SD card on the first boot. Of course, `nixos-install` is also available.

I've temporarily put up the built images at http://www.cs.helsinki.fi/u/tmtynkky/images/, but later on I'll auto-create the images from some cronjob with sane filenames, and also the U-Boots that are required. I'll put the final link into the wiki, along with some documentation; here's a draft:
# Board-specific installation steps
## Raspberry Pi

The `sd-image-raspberrypi.img` image copied to a SD card will boot without modifications.
Even though U-Boot shows up on the HDMI display, USB keyboards are not yet supported
by the RPi USB code. Also, the image won't work on a Raspberry Pi 2 yet. (It will be
supported by `sd-image-armv7l-linux.img` once RPi2 support is added to the mainline
kernel).
## Jetson TK1

The `sd-image-armv7l-linux.img` copied to a SD card or an USB stick will boot without any modifications,
but U-Boot needs to be flashed onto the board's internal eMMC memory beforehand via a microUSB cable.
The easiest way is to use https://github.com/NVIDIA/tegra-uboot-flasher-scripts, though unfortunately
that's currently not packaged in NixOS.
The only way to interact with U-Boot on this board is via the serial port.
## pcDuino3 Nano

After copying `sd-image-armv7l-linux.img` to a microSD card, an additional step is required to copy U-Boot to the card. Download `u-boot-sunxi-with-spl.bin` and run:

```
sudo dd if=u-boot-sunxi-with-spl.bin of=SDCARD bs=1024 seek=8
```
## Versatile Express (Cortex-A9) in QEMU

First, convert the downloaded `sd-image-armv7l-linux.img` to a new qcow2 formatted disk image (for example, `arm-vm.qcow2`) and resize it to the desired size (for example, `2.5G`):

```
qemu-img convert -O qcow2 sd-image-armv7l-linux.img arm-vm.qcow2
qemu-img resize vm.qcow2 2.5G
```

Then, to boot the VM, download U-Boot for the Versatile board (`uboot-vexpress_ca9x4_defconfig-2015.04_u-boot') and run:

```
qemu-system-arm -kernel uboot-vexpress_ca9x4_defconfig-2015.04_u-boot -M vexpress-a9 -serial stdio -sd arm-vm.qcow2 -m 512
```

U-Boot will be available over the emulated serial port connected to the stdio/terminal (i.e. NOT the graphical window displaying the framebuffer).
The amount of memory (`-m 512`) should be at least 512 megabytes, or you will get all sorts of funny behaviour if/when U-Boot tries to access nonexistent RAM.
Unfortunately, the maximum amount of memory is limited to 1 gigabyte.
# Configuration sample

A configuration for Raspberry Pi that reuses the SD image's partition layout:

```
{ config, pkgs, lib, ... }:
{
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_rpi;

  services.nixosManual.enable = false; # Manual doesn't currently evaluate on ARM

  fileSystems = {
    "/boot" = {
      device = "/dev/disk/by-label/NIXOS_BOOT";
      fsType = "vfat";
    };
    "/" = {
      device = "/dev/disk/by-label/NIXOS_SD";
      fsType = "ext4";
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8978
base-commit: 9bedb70520f87e6b8f2beacbf2a09ac457da56c8
