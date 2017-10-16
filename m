From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Mon, 16 Oct 2017 11:21:09 +0000
Message-ID: <29569.c336857444@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-336857444
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with my Orange Pi Zero but there is a .dts since kernel 4.13:

https://github.com/torvalds/linux/blob/master/arch/arm/boot/dts/sun8i-h2-plus-orangepi-zero.dts

Which I've confirmed is in the image.

My steps were:

1. Download https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/sd-image-armv7l-linux.img
2. `sudo bash -c "pv sd-image-armv7l-linux.img > /dev/mmcblk0"`
3. "[Building u-boot from your NixOS PC](https://nixos.wiki/wiki/NixOS_on_ARM#Building_u-boot_from_your_NixOS_PC)" using orangepi_zero_defconfig
4. `sudo dd if=u-boot-sunxi-with-spl.bin of=/dev/mmcblk0 bs=1024 seek=8 conv=notrunc`
