From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: apply GHC specific overrides before GHCJS
Date: Wed, 08 Mar 2017 12:06:51 +0000
Message-ID: <23610.rc104903682@nixpkgs.nixlore.dev>
In-Reply-To: <23610.rc104868395@nixpkgs.nixlore.dev>
References: <23610@nixpkgs.nixlore.dev> <23610.rc104868395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23610#discussion_r104903682
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -161,11 +163,17 @@ in rec {
>      };
>      ghcjs = callPackage ../development/haskell-modules {
>        ghc = compiler.ghcjs;
> -      compilerConfig = callPackage ../development/haskell-modules/configuration-ghcjs.nix { };
> +      compilerConfig =
> +        extendCompose
> +          (callPackage ../development/haskell-modules/configuration-ghcjs.nix { })
> +          (callPackage ../development/haskell-modules/configuration-ghc-7.10.x.nix { });

I noticed that `packageSetConfig` could be used, but I wasn't sure it was intended for this and `compilerConfig` sounds more fitting than `packageSetConfig`. Alternatively we could introduce a new argument `compilerBackendConfig` or make the `*Config` arguments take lists of configs. Anyway I'm gonna update the PR according to your suggestion.
