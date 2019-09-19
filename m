From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 19 Sep 2019 01:21:47 +0000
Message-ID: <68265.rc325955797@nixpkgs.nixlore.dev>
In-Reply-To: <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r325955797
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree/raspberrypi.nix b/pkgs/os-specific/linux/device-tree/raspberrypi.nix
> @@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation {
>  
>      cp ${raspberrypifw}/share/raspberrypi/boot/bcm*.dtb .
>  
> -    cp bcm2708-rpi-0-w.dtb bcm2835-rpi-zero-w.dtb
> +    cp bcm2708-rpi-zero-w.dtb bcm2835-rpi-zero-w.dtb

Here's where the change comes from:

 * https://github.com/raspberrypi/linux/commit/6f91b5dbfdb62a434571a73f2dc15181963e3bea#diff-13c461528c1bfe12f245cebb28715f16

I don't know if we want this to handle both possibilities of an older downstream kernel with the older name for the dtb or not.
