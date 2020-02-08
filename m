From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 11:03:48 +0000
Message-ID: <79468.rc376703537@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376648162@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376648162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376703537
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec-bsc/default.nix b/pkgs/development/compilers/bluespec-bsc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +, verilog
> +, xorg
> +, zlib
> +}:
> +
> +let
> +  gmp-static = gmp.override { withStatic = true; };
> +  ghcWithPackages = haskell.packages.ghc844.ghc.withPackages (g: (with g; [old-time regex-compat syb]));

Unfortunately, it doesn't. I run into 

```
/build/source/inst/bin/bsc -stdlib-names -bdir /build/source/build/bsvlib -p . -vsearch /build/source/build/bsvlib -no-use-prelude PreludeBSV.bsv
imperative statement (not BVI context)make[3]: *** [Makefile:25: /build/source/build/bsvlib/PreludeBSV.bo] Error 1
```

when trying to compile it with our default ghc (8.6.5 currently)

I added a comment in https://github.com/B-Lang-org/bsc/issues/20#issuecomment-583724030.
