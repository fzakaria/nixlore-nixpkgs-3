From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Haskell updates
Date: Mon, 30 Sep 2019 10:22:14 +0000
Message-ID: <69886.rc329506990@nixpkgs.nixlore.dev>
In-Reply-To: <69886.patch.f29e3b72df43@nixpkgs.nixlore.dev>
References: <69886@nixpkgs.nixlore.dev> <69886.patch.f29e3b72df43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69886#discussion_r329506990
X-GitHub-Login: peti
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

What part of `boost` does `cachix` need? Could you please document that in a comment?
