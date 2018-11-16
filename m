From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Fri, 16 Nov 2018 23:57:48 +0000
Message-ID: <49703.rc234381156@nixpkgs.nixlore.dev>
In-Reply-To: <49703.patch.170ce1595ec5@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev> <49703.patch.170ce1595ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#discussion_r234381156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -8,26 +8,8 @@ let
> [...]
> -  nvidia_x11 = nvidiaForKernel config.boot.kernelPackages;
> -  nvidia_libs32 =
> -    if versionOlder nvidia_x11.version "391" then
> -      ((nvidiaForKernel pkgs.pkgsi686Linux.linuxPackages).override { libsOnly = true; kernel = null; }).out
> -    else
> -      (nvidiaForKernel config.boot.kernelPackages).lib32;
> +  nvidia_x11 = if elem "nvidia" drivers then cfg.package else null;
> +  nvidia_libs32 = nvidia_x11.lib32;

Since the `lib32` attribute of the derivation is only there if the 32bit version isn't bundled directly with it, shouldn't this be `nvidia_x11.lib32 or nvidia_x11`?
