From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sun, 07 Nov 2021 00:30:49 +0000
Message-ID: <67902.rc744184041@nixpkgs.nixlore.dev>
In-Reply-To: <67902.rc744176552@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev> <67902.rc744176552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#discussion_r744184041
X-GitHub-Login: samueldr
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

Nope, `nixos-install` is only a fancy wrapper around `nixos-rebuild`. If it can't be done with `nixos-rebuild` it can't be done with `nixos-install`.

The reason the SD image has the *Platform Firmware* (U-Boot) available at the front of the disk is because it's being put there during the image build. The *Platform Firmware* partition for the Raspberry Pi is totally decoupled from the actual in-use system.
