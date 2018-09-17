From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 17:49:55 +0000
Message-ID: <46453.rc218164933@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218128337@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218128337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218164933
X-GitHub-Login: ElvishJerricco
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

That's probably a good change, IMO
