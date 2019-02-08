From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi3 Aarch64: Inconsistent uboot binary names
Date: Fri, 08 Feb 2019 03:43:09 +0000
Message-ID: <55112.c461680733@nixpkgs.nixlore.dev>
In-Reply-To: <55112@nixpkgs.nixlore.dev>
References: <55112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55112#issuecomment-461680733
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I am unsure, since I have never actually used the raspberry `boot.loader.raspberryPi` options.

It looks like this is some kind of impedence mismatch between the `sd_image` generation, which only cares for aarch64 and sets up the image as it deems right, while the `uboot-builder.sh` has been written in a more "universal" way, working with any of the raspberry pi, always using the same resulting filename whether it's the 1, 2 or 3 families. This oversight in file naming is probably not intentional, but it is also not a huge issue. In the end, this is like most bootloader issues, hard to do properly, cleaning up behind ourselves is always a bit dangerous, in case there were some non-declaratively-declared actions made by the end-user.

I think the proper solution, if it is desired to fix the annoynance, would be to make the `uboot-builder.sh` script use the same file names as the sd image builders as there is one situation where two u-boot.bin files are required; [an armv7l image for both the 2 and 3 families](https://github.com/NixOS/nixpkgs/blob/ce8c243699808355e0a550c7bdebf4ca94f0480d/nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix#L50-L51).

I will also add that none of the `boot.loader.raspberrypi` options are required for using NixOS on a raspberry pi (at least for the aarch64 family). The way aarch64+u-boot+NixOS is built, NixOS can be totally unaware about the actual u-boot binary, it will only handle building the "extlinux.conf" file that *any* u-boot can read for booting. Though, it's not necessarily a bad idea either to have NixOS manage u-boot, if it updates it properly whenever needed.
