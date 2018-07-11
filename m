From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Wed, 11 Jul 2018 16:21:36 +0000
Message-ID: <43070.rc201756812@nixpkgs.nixlore.dev>
In-Reply-To: <43070.patch.b17b3b6d6dfe@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev> <43070.patch.b17b3b6d6dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#discussion_r201756812
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -148,7 +158,9 @@ let
>        '';
>      });
>  
> -in package-set { inherit pkgs stdenv callPackage; } self // {
> +in genAttrs (ghc.passthru.bootPackages or []) (name: ghc."${haskellLib.toOutputName name}") //

You should leave off the ```passthru``` part. It should just be ghc.bootPackages.
