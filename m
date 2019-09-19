From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 19 Sep 2019 17:28:21 +0000
Message-ID: <68265.rc326294661@nixpkgs.nixlore.dev>
In-Reply-To: <68265.rc325955797@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.rc325955797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r326294661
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

Yeah, that was my thought too. I wasn't sure how likely a user would rely on an older kernel revision, while using a newer nixpkgs. Unlikely I guess, and at that point, they may as well patch this package in their overlay.
