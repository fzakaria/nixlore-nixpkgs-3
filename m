From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sat, 06 Nov 2021 23:28:10 +0000
Message-ID: <67902.rc744179653@nixpkgs.nixlore.dev>
In-Reply-To: <67902.rc744176552@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev> <67902.rc744176552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#discussion_r744179653
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/firmware-builder.nix
> @@ -0,0 +1,27 @@
> [...]
> +      pkgs.ubootRaspberryPi2
> +    else if version == 3 then
> +      if stdenv.hostPlatform.isAarch64 then
> +        pkgs.ubootRaspberryPi3_64bit
> +      else
> +        pkgs.ubootRaspberryPi3_32bit
> +    else
> +      throw "U-Boot is not yet supported on the Raspberry Pi 4.";

Good point, and thanks for the pointers!

I was actually wondering if I could use `nixos-install` to refresh the firmware (and `config.txt` along with it) ...
