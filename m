From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Wed, 04 Jul 2018 21:25:13 +0000
Message-ID: <43017.rc200202674@nixpkgs.nixlore.dev>
In-Reply-To: <43017.rc200104928@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev> <43017.rc200104928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#discussion_r200202674
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -115,68 +118,78 @@ in rec {
> [...]
>        buildHaskellPackages = bh.packages.ghcHEAD;
> -      ghc = bh.compiler.ghcHEAD;
> +      compiler = compiler.ghcHEAD;
>        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-head.nix { };
>      };
>      ghcjs = packages.ghcjs82;
>      ghcjs710 = callPackage ../development/haskell-modules rec {
> -      buildHaskellPackages = ghc.bootPkgs;

`ghc.bootPkgs` would become `compiler.bootPkgs` here. The idea is we are using the same package set we used to build GHCJS to build Setup.hs.
