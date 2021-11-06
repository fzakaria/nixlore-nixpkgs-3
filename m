From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sat, 06 Nov 2021 23:18:24 +0000
Message-ID: <67902.rc744178864@nixpkgs.nixlore.dev>
In-Reply-To: <67902.rc744176552@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev> <67902.rc744176552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#discussion_r744178864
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

Like a BIOS update would, the update needs to be applied mindfully by the owner.

@Gerschtli wrote good instructions for doing the update:

 - https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4#Updating_U-Boot
 - https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-959797355

Hopefully we can figure out a good "user story" for updating the platform firmware, one that does not require making a plethora of platform-specific configurations in the options.

(Relatedly, [I wrote about planning for a better NixOS on ARM](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm/15346), and one of the goals **is** to push managing the platform firmware outside of the direct OS update lifecycle, for all distros.)
