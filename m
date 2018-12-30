From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sun, 30 Dec 2018 12:39:24 +0000
Message-ID: <49703.rc244533051@nixpkgs.nixlore.dev>
In-Reply-To: <49703.rc234381156@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev> <49703.rc234381156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#discussion_r244533051
X-GitHub-Login: FRidh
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

If it isn't bundled, the `lib32` attribute is added. If it is bundled, it is put in the `lib32` output.
