From: "erobl" <erobl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 07 Feb 2019 07:44:00 +0000
Message-ID: <22014.c461317436@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461317436
X-GitHub-Login: erobl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the image for the unstable channel and it boots with no changes, however, u-boot does fail to start the operating system. 

The output when it boots is the following:
```
U-Boot 2019.01 (Jan 14 2019 - 22:02:36 +0000)

DRAM:  448 MiB
RPI 3 Model A+ (0x9020e0)
MMC:   mmc@7e202000: 0, sdhci@7e300000: 1
Loading Environment from FAT... *** Warning - bad CRC, using default environment

In:    serial
Out:   vidconsole
Err:   vidconsole
Net:   No ethernet found.
starting USB...
USB0:   scanning bus 0 for devices... Timeout poll on interrupt endpoint
Failed to get keyboard state from device 1ea7:0912
1 USB Device(s) found
       scanning usb for storage devices... 0 Storage Device(s) found
Hit any key to stop autoboot:  0
switch to partitions #0, OK
mmc0 is current device
Scanning mmc 0:1...
Found /extlinux/extlinux.conf
Retrieving file: /extlinux/extlinux.conf
793 bytes read in 3 ms (257.8 KiB/s)
------------------------------------------------------------
1:	NixOS - Default
Enter choice: 1:	NixOS - Default
Retrieving file: /extlinux/../nixos/qk6yc4hyb72xwfsz2kba0mk3976q6l8b-initrd-initrd
7054116 bytes read in 296 ms (22.7 MiB/s)
Retrieving file: /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-Image
27181568 bytes read in 1131 ms (22.9 MiB/s)
append: systemConfig=/nix/store/j8ysbg9626znmm18gjiqj65s3ra85ylr-nixos-system-nixos-19.03pre168466.47aad6e9b54 init=/nix/store/j8ysbg9626znmm18gjiqj65s3ra85ylr-nixos-system-nixos-19.03pre168466.47aad6e9b54/init loglevel=7 cma=32M console=ttyS0,115200n8 console=ttyAMA0,115200n8 console=tty0
Retrieving file: /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-dtbs/broadcom/bcm2837-rpi-3-a-plus.dtb
** Unable to read file /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-dtbs/broadcom/bcm2837-rpi-3-a-plus.dtb **
Skipping nixos-default for failure retrieving fdt
SCRIPT FAILED: continuing...
Card did not respond to voltage select!

Device 0: unknown device
No ethernet found.
missing environment variable: pxeuuid
Retrieving file: /extlinux/pxelinux.cfg/00000000
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/0000000
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/000000
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/00000
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/0000
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/000
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/00
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/0
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/default-arm-bcm283x
No ethernet found.
Retrieving file: /extlinux/pxelinux.cfg/default-arm
No ethernet found.
Retrieving fileextlinux/pxelinux.cfg/default
No ethernet found.
Config file not found
No ethernet found.
No ethernet found.
U-Boot> 
```

It seems like `** Unable to read file /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-dtbs/broadcom/bcm2837-rpi-3-a-plus.dtb **` is the part where it fails to boot.

The new u-boot version has this line as `** Unable to read file /extlinux/../nixos/66n96qy788xvq3783m4gn1gciym7nb1g-linux-4.14.98-dtbs/broadcom/bcm283x-rpi-other.dtb **`, which means the new version is probably required.

Edit: I renamed `whatever/bcm2837-rpi-3-b.dtb` to `whatever/bcm2837-rpi-3-a-plus.dtb` and it booted to the normal shell. I'm not sure what would let us point to that, since presumably there's a `bcm2837-rpi-3-b-plus.dtb` to which u-boot points to `bcm2837-rpi-3-b.dtb`, but at least it works now.
