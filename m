From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Wed, 03 May 2017 13:22:50 +0000
Message-ID: <25398.rc114542096@nixpkgs.nixlore.dev>
In-Reply-To: <25398.rc114537319@nixpkgs.nixlore.dev>
References: <25398@nixpkgs.nixlore.dev> <25398.rc114537319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398#discussion_r114542096
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -63,7 +63,8 @@ assert enableSplitObjs == null;
>  let
>  
>    inherit (stdenv.lib) optional optionals optionalString versionOlder versionAtLeast
> -                       concatStringsSep enableFeature optionalAttrs toUpper;
> +                       concatStringsSep enableFeature optionalAttrs toUpper
> +                       filter isDerivation makeLibraryPath;

Ah yes, sloppy me.. Updated.
