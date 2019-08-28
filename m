From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell: get cabal-install 3.0.0.0 building on ghc-8.6.5 and ghc-8.8.1
Date: Wed, 28 Aug 2019 13:28:51 +0000
Message-ID: <67624.rc318579902@nixpkgs.nixlore.dev>
In-Reply-To: <67624.patch.f88e075bae43@nixpkgs.nixlore.dev>
References: <67624@nixpkgs.nixlore.dev> <67624.patch.f88e075bae43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67624#discussion_r318579902
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -109,13 +96,21 @@ self: super: {
>      url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/cabal-doctest-1.0.6.patch";
>      sha256 = "0735mkxhv557pgnfvdjakkw9r85l5gy28grdwg929m26ghbf9s8j";
>    });
> -  QuickCheck = appendPatch super.QuickCheck (pkgs.fetchpatch {

This QuickCheck patch is no longer needed because hackage-packages.nix has a recent version of QuickCheck.
