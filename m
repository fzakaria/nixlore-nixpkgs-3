From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Fri, 06 Apr 2018 05:59:04 +0000
Message-ID: <22014.c379156366@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-379156366
X-GitHub-Login: timclassic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried booting the sd-image-aarch64-linux.img from https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/ on a Raspberry Pi 3B+ and it failed to boot at all.  I then updated the firmware files in the /boot filesystem to the latest from https://github.com/raspberrypi/firmware/tree/master/boot and this allowed U-boot to load.  However, U-Boot tried (and failed) to load "bcm283x-rpi-other.dtb" which appears to be a placeholder name to indicate an unknown model.  I suspect like I'm out of luck for the moment.

However, I found a few related patches to U-Boot:
* https://lists.denx.de/pipermail/u-boot/2018-April/324722.html
* https://lists.denx.de/pipermail/u-boot/2018-April/324724.html

Is there already work underway to support the Pi 3B+ in NixOS, and I just haven't found it yet?  I'm happy to open a separate issue if appropriate.
