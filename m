From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add unstable variant
Date: Wed, 04 Jan 2017 20:50:27 +0000
Message-ID: <21578.rc94662543@nixpkgs.nixlore.dev>
In-Reply-To: <21578.rc94514311@nixpkgs.nixlore.dev>
References: <21578@nixpkgs.nixlore.dev> <21578.rc94514311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21578#discussion_r94662543
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -22,12 +22,18 @@ let
>  
>    kernel = config.boot.kernelPackages;
>  
> -  splKernelPkg = kernel.spl;
> -  zfsKernelPkg = kernel.zfs;
> -  zfsUserPkg = pkgs.zfs;
> +  packages = if lib.versionAtLeast kernel.kernel.version "4.9" then {

This is indeed questionable.
I will replace it by an assert and a feature flag, to lead people to the right direction.
