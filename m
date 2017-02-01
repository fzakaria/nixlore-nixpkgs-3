From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: support building with integer-simple
Date: Wed, 01 Feb 2017 10:43:38 +0000
Message-ID: <22121.rc98867493@nixpkgs.nixlore.dev>
In-Reply-To: <22121.patch.2f7537109c12@nixpkgs.nixlore.dev>
References: <22121@nixpkgs.nixlore.dev> <22121.patch.2f7537109c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121#discussion_r98867493
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -1,6 +1,16 @@
>  { pkgs, callPackage, stdenv, buildPlatform, targetPlatform }:
>  
> -rec {
> +let # These are the GHC versions that support building with integer-simple.

This list contains every compiler we have except 7.0.4, I believe. Assuming that newer versions released in the future will probably support this feature, too, would it make sense to invert this logic, i.e. to list those compilers that *don't* support a `gmp`-less build? That would make this list shorter and it would remove the need to do manual maintenance in the future because new compiler versions are implicitly supported the moment we add them.
