From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 04:09:44 +0000
Message-ID: <44621.rc209140319@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208992378@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208992378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209140319
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -97,7 +96,7 @@ in
>      system.build.sdImage = pkgs.stdenv.mkDerivation {
>        name = config.sdImage.imageName;
>  
> -      buildInputs = with pkgs; [ dosfstools e2fsprogs mtools libfaketime utillinux ];
> +      nativeBuildInputs = with pkgs.buildPackages; [ dosfstools e2fsprogs mtools libfaketime utillinux ];

Ah, indeed `callPackage` can take a function. That can be used then without any changes to other places. Well, except the other places that do this `buildPackages` hack need to be fixed up to use `callPackage` as well.

> But I'm not sure that's any more elegant than just being explicit...

The fact that `nativeBuildInputs` works correctly in 99% of the cases (i.e. every package included from `all-packages.nix`) but _silently_ does the wrong thing when not inside `callPackage` is really, really terrible. If adding a `callPackage` to those 1% cases makes them work like the 99% cases then that's the correct action. And then `mkDerivation` should be changed to throw an error when cross-compiling and not inside `callPackage` instead of silently doing the wrong thing.
