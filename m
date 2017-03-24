From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Fri, 24 Mar 2017 22:21:58 +0000
Message-ID: <23614.rc108010532@nixpkgs.nixlore.dev>
In-Reply-To: <23614.patch.b22690d8eccf@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev> <23614.patch.b22690d8eccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#discussion_r108010532
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
> @@ -4,13 +4,21 @@
> [...]
>  { pkgs }:
>  
> +with import ./lib.nix { inherit pkgs; };
> +
>  let
>    removeLibraryHaskellDepends = pnames: depends:
>      builtins.filter (e: !(builtins.elem (e.pname or "") pnames)) depends;
> +  addSetupDependGlobally = excludes: pset: dep:

Wouldn't it be easier to wrap the `mkDerivation` function in the package set to add those dependencies? That would be one override, rather than one override per package in the whole set.
