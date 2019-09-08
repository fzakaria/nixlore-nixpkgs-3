From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 08 Sep 2019 04:12:07 +0000
Message-ID: <68265.c529167953@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-529167953
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uboot support is not available upstream, as far as I can tell.

The last time I checked (a couple weeks ago) u-boot were waiting on the mainline kernel to produce a device tree file, so that u-boot could sync theirs from the mainline kernel. [I'm not sure this is the latest patch set](https://patchwork.ozlabs.org/cover/1136356/). AFAIK it means it's mostly a question of time, and that mainline and u-boot support should coincide nicely.

> The raspberry pi sdcard build is broken, both due to the lack of uboot, and because the issue of selecting the correct kernel.

This is a hard situation. The `sd_image` is *not* a raspberry pi image. It is a generic AArch64 image, which for convenience has the raspberry pi firmware pre-baked into. It should and always will use the mainline kernel. This means that for as long as the raspberry pi 4 is not supported in the aarch64 defconfig, it will not work with the Rapsberry Pi 4. Though, we should be able to add the right firmware files so that its firmware partition works on both the 3 family and 4 when that happens in u-boot.

Though with that said, we shouldn't make it harder than necessary to build an image for the Raspberry Pi 4. What I was considering, in the past few weeks, is to have a raspberry-pi specific image builder, that doesn't rely on u-boot, but rather on the specific raspberry pi boot chain. The main drawback would be the loss of generation selection at boot, but if we're careful, it may produce images that are easier to deal with the raspberry pi-isms compared to u-boot and its generic handling of things.

Thoughts?
