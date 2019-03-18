From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Mon, 18 Mar 2019 00:43:23 +0000
Message-ID: <22014.c473733135@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-473733135
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr funnily, I'm working on figuring this all out these current days.

Leaving the interesting bits I found here if it helps you figure things out quicker than I am

* * * 

 * https://github.com/ikwzm/dtbocfg
 * [WIP derivation](https://gist.github.com/samueldr/d6f36a6100af4cdfb0f84908268f6f3a)

> Device Tree Overlay is a mechanism that enables dynamic loading/unloading of a new device tree blob on top of the kernel device tree. Device Tree Overlay was first introduced in Linux Kernel version 3.19.

With this project I am able to make things look like they'll work. I was at the cusp of making this work, but didn't have time to finish working on it.

Using the device-native DTB, which the mainline kernel can boot from, I was able to use the downstream [spi0-cs-overlay.dts](https://github.com/raspberrypi/linux/blob/rpi-4.19.y/arch/arm/boot/dts/overlays/spi0-cs-overlay.dts) to make the kernel react and add the SPI interface, but that setup failed with error -517.  I am suspecting that using the built-in DTB of the Raspberry Pi is the issue, and now switched to a test image which uses u-boot which uses the mainline built DTB.

Though this fails, and someone else apparently figured things out:

 * https://github.com/notro/tinydrm/wiki/board:-Raspberry-Pi#device-tree-overlay-in-mainline

I'm currently "here", in the process, just about to rebuild the device trees with the compiler configured to output symbols, and probably will digress in adding support to the extlinux generation for an alternative source for the DTBs, as of right now it's [pretty hardcoded](https://github.com/NixOS/nixpkgs/blob/b3c0c2e989edd9b2bbb4337b0aa57f4a4a582ceb/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh#L76-L82).

* * *

**UPDATE, late 2019**

For anyone seeing this comment, #60422 has been merged. The dtbs are less hardcoded. This is a nixos-rebuild / boot time thing.
