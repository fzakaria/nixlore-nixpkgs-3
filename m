From: "Vourhey" <Vourhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RaspberryPi 3 aarch64 image doesn't boot
Date: Thu, 03 Oct 2019 12:11:28 +0000
Message-ID: <70320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70320
X-GitHub-Login: Vourhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I got the image from https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/ aarch64 version and wrote it on a SD card, but it doesn't boot

**To Reproduce**
Steps to reproduce the behavior:
1. Write the image on a SD card
```
dd if=sd-nixos.img of=/dev/sda
```
2. Insert to RaspberryPi 3 Model B
3. Connect UART cable as described [here](https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi)
4. See

```
U-Boot 2018.07 (Jul 09 2018 - 14:24:14 +0000)

DRAM:  948 MiB
RPI 3 Model B (0xa02082)
MMC:   mmc@7e202000: 0, sdhci@7e300000: 1
Loading Environment from FAT... *** Warning - bad CRC, using default environment

Failed (-5)
In:    serial
Out:   vidconsole
Err:   vidconsole
Net:   No ethernet found.
starting USB...
USB0:   scanning bus 0 for devices... 3 USB Device(s) found
       scanning usb for storage devices... 0 Storage Device(s) found
Hit any key to stop autoboot:  0
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:1...
Found /extlinux/extlinux.conf
Retrieving file: /extlinux/extlinux.conf
804 bytes read in 2 ms (392.6 KiB/s)
------------------------------------------------------------
1:      NixOS - Default
Enter choice: 1:        NixOS - Default
Retrieving file: /extlinux/../nixos/4n8f7w3zvin3fxvs5km8qmypc9a92lca-initrd-initrd
6853747 bytes read in 291 ms (22.5 MiB/s)
Retrieving file: /extlinux/../nixos/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-Image
30059008 bytes read in 1255 ms (22.8 MiB/s)
append: systemConfig=/nix/store/sy8zfls2p4g2p7wjls4vyw487a794bkz-nixos-system-nixos-19.03.git.56b9f6fc8e1 init=/nix/store/sy8zfls2p4g2p7wjls4vyw487a794bkz-nixos-system-nixos-19.03.git.56b9f6fc8e1/init loglevel=7 cma=32M console=ttyS0,115200n8 console=ttyAMA0,115200n8 console=tty0 console=ttyS1,115200n8
Retrieving file: /extlinux/../nixos/zbpbdvcazhh44sfzv9rgy9wllnab66v5-linux-4.18.7-dtbs/broadcom/bcm2837-rpi-3-b.dtb
13265 bytes read in 4 ms (3.2 MiB/s)
## Flattened Device Tree blob at 02600000
   Booting using the fdt blob at 0x2600000
   reserving fdt memory region: addr=0 size=1000
   Using Device Tree in place at 0000000002600000, end 00000000026063d0

Starting kernel ...
```

And it doesn't boot. All I can see is `Starting kernel...` and nothing happens 

**Expected behavior**
RaspberryPi boots and I can connect via UART

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70320
