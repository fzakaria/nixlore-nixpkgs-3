From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64 support on Jetson TX1
Date: Mon, 24 Jul 2017 02:27:25 +0000
Message-ID: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Jetson TX1 would make a pretty decent build server for aarch64, so I'm trying to get mine running under NixOS. I'm using this issue as an umbrella issue to track all of the known defects. I will update it as I encounter new issues or resolve old ones.

I'm using @dezgeg's aarch64 install image, found here: 
https://www.cs.helsinki.fi/u/tmtynkky/sd-image-aarch64-linux.img

The board ships with an NVIDIA-modified version of `u-boot`. The Debian wiki suggests that you need to install mainline `u-boot` to boot Debian, but that does not appear to be a requirement for NixOS, though NixOS will work (more or less) with mainline `u-boot` as well. (See discussion below for pros/cons.) If you want to install Debian's U-Boot to the board, follow the procedure shown here: https://wiki.debian.org/InstallingDebianOn/NVIDIA/Jetson-TX1

(When I originally posted this issue, I was using Debian's `u-boot`, but I am now using the NVIDIA `u-boot` from the NVIDIA L4T R24.2.1 release, as that seems to have the fewest issues. See below.)

Next, you must tell U-Boot how to find the DTBs that NixOS installs for this board. From the U-Boot prompt (interrupt the boot process to get there):

```
env set fdtfile "nvidia/tegra210-p2371-2180.dtb"
env save
```

### Issues

- [ ] `nouveau` driver fails
- [x] ~~`xusb.bin` firmware needed in `initrd`~~
- [ ] Only 1 CPU is recognized

## `nouveau` driver fails

If you use mainline `u-boot` on the Jetson TX1, the install image will attempt to load `nouveau`. On my board, this caused problems: https://gist.github.com/dhess/aee9edcdf672e6ddffb10bee7791a84c (Note that @dezgeg got it to work with the mainline `2017.07` version of `u-boot` on his board; see below.)

As a workaround, I manually blacklisted `nouveau` in `/boot/extlinux/extlinux.conf` in the install image, and added it to `boot.blacklistedKernelModules` in my final config.

(As @dezgeg notes in the thread below, with the stock NVIDIA `u-boot`, the kernel will not attempt to load the `nouveau' driver. I can confirm this works on my board as well.)

## ~~`xusb.bin` firmware needed in `initrd`~~

This has been fixed in the latest install image by @dezgeg.

## Only 1 CPU is recognized

```
cat /proc/cpuinfo
processor       : 0
BogoMIPS        : 38.40
Features        : fp asimd evtstrm aes pmull sha1 sha2 crc32 cpuid
CPU implementer : 0x41
CPU architecture: 8
CPU variant     : 0x1
CPU part        : 0xd07
CPU revision    : 1
```

This problem, too, is mentioned on the Debian wiki. This patch fixes the issue (I have now tested it and confirmed):

https://patchwork.ozlabs.org/patch/744215/

@dezgeg also discovered that if you use the stock NVIDIA `u-boot` from the NVIDIA L4T R24.2.1 release (version `U-Boot 2015.07-rc2-g78c8468 (Nov 09 2016 - 19:39:36 -0800)`) and set the following `u-boot` environment variables:

```
env set fdtfile "nvidia/tegra210-p2371-2180.dtb"
env set fdt_copy_node_names /cpus:/psci
env save
```

then all 4 CPUs are recognized without the need for the patch cited above. However, in my testing, this is the only NVIDIA `u-boot` version for which this works. Notably, the latest R28.1 `u-boot` does not appear to enable MP support without the cited patch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27602
