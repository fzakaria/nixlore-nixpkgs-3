From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 19 Sep 2019 10:10:31 +0000
Message-ID: <68265.rc326094954@nixpkgs.nixlore.dev>
In-Reply-To: <68265.rc325955797@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.rc325955797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r326094954
X-GitHub-Login: tkerber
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

Intesting. Here the dtb's are grabbed from `raspberrypifw` however, which just consists of binary blobs. Makes me question if that's the right approach, but for now, the firmware package has only one version in the repo, and it's quite unlikely anyone will override it with an older version, imo.
