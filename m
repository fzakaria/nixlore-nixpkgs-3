From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] stdenv, haskell: bonafied GHCJS cross compilation without stdenv.cc
Date: Mon, 30 Dec 2019 22:54:14 +0000
Message-ID: <74090.rc362115945@nixpkgs.nixlore.dev>
In-Reply-To: <74090.patch.6078f094c638@nixpkgs.nixlore.dev>
References: <74090@nixpkgs.nixlore.dev> <74090.patch.6078f094c638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74090#discussion_r362115945
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -121,9 +121,12 @@ stageFuns: let
> [...]
> -      then buildPackages.clang
> -      else buildPackages.gcc;
> +      if buildPackages.stdenv.hasCC
> +      then
> +        if buildPackages.stdenv.cc.isClang or false
> +        then buildPackages.clang
> +        else buildPackages.gcc
> +      else buildPackages.stdenv.cc;

is this always null?
