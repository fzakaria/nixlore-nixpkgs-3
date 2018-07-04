From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Wed, 04 Jul 2018 12:02:52 +0000
Message-ID: <43017.rc200104928@nixpkgs.nixlore.dev>
In-Reply-To: <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev> <43017.patch.bbbf0d853937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#discussion_r200104928
X-GitHub-Login: kirelagin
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

I have no idea how ghcjs works, but I really don’t understand this part. `buildHaskellPackages` are packages used for `Setup.hs` (at least I think I read something like this in comments). So why is it `ghc.bootPkgs` here?
(I guess, cc @Ericson2314 as well)
