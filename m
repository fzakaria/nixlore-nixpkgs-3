From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ZfsUnstable: 0.7.0-rc2 -> 0.7.0-rc3
Date: Sat, 21 Jan 2017 22:50:12 +0000
Message-ID: <22020.rc97208535@nixpkgs.nixlore.dev>
In-Reply-To: <22020.patch.56c6a4391f25@nixpkgs.nixlore.dev>
References: <22020@nixpkgs.nixlore.dev> <22020.patch.56c6a4391f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22020#discussion_r97208535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -13,11 +13,11 @@ let
> [...]
> +  common = { version, sha256, extraPatches, spl, incompatibleKernelVersion ? null } @ args:
>      if buildKernel &&
> -       (inkompatibleKernelVersion != null) &&
> -       versionAtLeast kernel.version inkompatibleKernelVersion then
> -      throw "linux v${kernel.version} is not yet supported by zfsonlinux v${version}"
> +       (incompatibleKernelVersion != null) &&
> +       versionAtLeast kernel.version incompatibleKernelVersion then
> +      throw "Linux v${kernel.version} is not yet supported by zfsonlinux v${version}. Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable."

this error message might become a problem, once unstable is also not compatible with mainline...
