From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC: Normalize derivations is a few simple-hash preserving ways
Date: Wed, 03 Jan 2018 22:14:37 +0000
Message-ID: <33399.rc159541474@nixpkgs.nixlore.dev>
In-Reply-To: <33399.patch.0df29e125997@nixpkgs.nixlore.dev>
References: <33399@nixpkgs.nixlore.dev> <33399.patch.0df29e125997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33399#discussion_r159541474
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/6.10.4.nix b/pkgs/development/compilers/ghc/6.10.4.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>    name = "ghc-${version}";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/dist/${version}/${name}-src.tar.bz2";
> +    url = "https://downloads.haskell.org/~ghc/${version}/ghc-${version}-src.tar.bz2";

`${name}` is a bad shorthand because the name is prefixed for cross compilers.
