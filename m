From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sat, 06 Nov 2021 22:44:13 +0000
Message-ID: <67902.rc744176552@nixpkgs.nixlore.dev>
In-Reply-To: <67902.patch.7d52b30e750d@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev> <67902.patch.7d52b30e750d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#discussion_r744176552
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

This is the error message I saw. So probably this part has gone out of sync.
