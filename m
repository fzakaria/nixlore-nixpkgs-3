From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC: Normalize derivations is a few simple-hash preserving ways
Date: Wed, 03 Jan 2018 22:36:13 +0000
Message-ID: <33399.rc159545207@nixpkgs.nixlore.dev>
In-Reply-To: <33399.rc159541474@nixpkgs.nixlore.dev>
References: <33399@nixpkgs.nixlore.dev> <33399.rc159541474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33399#discussion_r159545207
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

@bjornfor so we prefix for `target != host` and suffix for `host != build` :D. The former actually creates a meaningfully different derivation, while the latter ought to just be the implementation detail you want to hide. So don't worry, nothing here gets you farther from that.
