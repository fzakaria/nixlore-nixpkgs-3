From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 15:59:15 +0000
Message-ID: <46453.rc218128337@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218128337
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -190,20 +187,10 @@ let
> [...]
> -  allBuildInputs = propagatedBuildInputs ++ otherBuildInputs;
> -
> -  haskellBuildInputs = stdenv.lib.filter isHaskellPkg allBuildInputs;
> -  systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
> -
> -  # When not cross compiling, also include Setup.hs dependencies.
> -  ghcEnv = ghc.withPackages (p:
> -    haskellBuildInputs ++ stdenv.lib.optional (!isCross) setupHaskellDepends);

A notable difference with how it's now is that setupHaskellDepends are always included in the shell. It now uses this here to determine which haskell packages to include: https://github.com/NixOS/nixpkgs/blob/463704a62e3564b951eff84909eeffea4d728130/pkgs/development/haskell-modules/lib.nix#L358-L383
