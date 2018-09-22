From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Sat, 22 Sep 2018 17:34:11 +0000
Message-ID: <46453.rc219677759@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218128337@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218128337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r219677759
X-GitHub-Login: Ericson2314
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

Now that code is deleted, so where does it happen now?
