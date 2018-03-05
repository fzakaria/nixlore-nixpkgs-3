From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: 2017.11 -> 2018.03, cross fixes, Rock64 support
Date: Mon, 05 Mar 2018 22:21:40 +0000
Message-ID: <36232.rc172349166@nixpkgs.nixlore.dev>
In-Reply-To: <36232.patch.b2d77fe60468@nixpkgs.nixlore.dev>
References: <36232@nixpkgs.nixlore.dev> <36232.patch.b2d77fe60468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36232#discussion_r172349166
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -34,20 +34,31 @@ let
> [...]
> +    depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>      hardeningDisable = [ "all" ];
>  
> -    makeFlags = [ "DTC=dtc" ] ++ extraMakeFlags;
> +    makeFlags = [
> +      "DTC=dtc"
> +      "ARCH=${if hostPlatform.platform.kernelArch == "arm64" then "arm"

Actually, setting `$ARCH` shouldn't be required with U-Boot? It's auto-set by `CONFIG_SYS_ARCH` from the defconfig.
