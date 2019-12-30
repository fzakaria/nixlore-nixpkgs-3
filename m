From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] stdenv, haskell: bonafied GHCJS cross compilation without stdenv.cc
Date: Mon, 30 Dec 2019 22:58:19 +0000
Message-ID: <74090.rc362116540@nixpkgs.nixlore.dev>
In-Reply-To: <74090.patch.d8dd3014120a@nixpkgs.nixlore.dev>
References: <74090@nixpkgs.nixlore.dev> <74090.patch.d8dd3014120a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74090#discussion_r362116540
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -156,7 +160,9 @@ let
>      "--libsubdir=\\$abi/\\$libname"
>      (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghc.name}")
>      (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
> +  ] ++ optionals stdenv.hasCC [

This is a little weird considering https://github.com/haskell/cabal/issues/6466. Isn't --with-gcc always needed for GHC?
