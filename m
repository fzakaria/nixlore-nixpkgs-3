From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Haskell updates
Date: Mon, 30 Sep 2019 11:59:40 +0000
Message-ID: <69886.rc329538887@nixpkgs.nixlore.dev>
In-Reply-To: <69886.rc329506990@nixpkgs.nixlore.dev>
References: <69886@nixpkgs.nixlore.dev> <69886.rc329506990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69886#discussion_r329538887
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -94,11 +94,9 @@ self: super: builtins.intersectAttrs super {
> [...]
>    sfml-audio = appendConfigureFlag super.sfml-audio "--extra-include-dirs=${pkgs.openal}/include/AL";
>  
> -  cachix = overrideCabal (addBuildTools (enableSeparateBinOutput super.cachix) [pkgs.boost]) (drv: {
> -    postPatch = (drv.postPatch or "") + ''
> -      substituteInPlace cachix.cabal --replace "c++14" "c++17"
> -    '';
> -  });
> +  cachix = addBuildTools (enableSeparateBinOutput super.cachix) [pkgs.boost];

See 821676200d6f65c9eb4584e393af1204eeb7e363
