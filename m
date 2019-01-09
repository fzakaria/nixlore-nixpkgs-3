From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Wed, 09 Jan 2019 17:30:28 +0000
Message-ID: <49703.rc246472113@nixpkgs.nixlore.dev>
In-Reply-To: <49703.rc245864958@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev> <49703.rc245864958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#discussion_r246472113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -5,34 +5,17 @@
> [...]
> -      (nvidiaForKernel config.boot.kernelPackages).lib32;
> +  nvidia_x11 = let
> +    drivers = config.services.xserver.videoDrivers;
> +    isDeprecated = str: (hasPrefix "nvidia" str) && (str != "nvidia");
> +    hasDeprecated = drivers: any isDeprecated drivers;
> +  in if (hasDeprecated drivers) then
> +    throw ''
> +      Selecting an nvidia driver has been modified for NixOS 19.03. The version is now set using `hardware.nvidia.package`.

Yeah, I guess it should be fine to simply add one "legacy" example and maybe also one "beta" example.
