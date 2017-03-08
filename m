From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: apply GHC specific overrides before GHCJS
Date: Wed, 08 Mar 2017 08:42:55 +0000
Message-ID: <23610.rc104868395@nixpkgs.nixlore.dev>
In-Reply-To: <23610.patch.b9c7d291bc38@nixpkgs.nixlore.dev>
References: <23610@nixpkgs.nixlore.dev> <23610.patch.b9c7d291bc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23610#discussion_r104868395
X-GitHub-Login: peti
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

Why don't you pass the ghc-7.10.x-related overrides as `packageSetConfig` here? That would rectify the need for function composition.
