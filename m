From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskell-generic-builder: Add option to disable library-for-ghci
Date: Tue, 02 Apr 2019 06:47:42 +0000
Message-ID: <58743.c478866824@nixpkgs.nixlore.dev>
In-Reply-To: <58743@nixpkgs.nixlore.dev>
References: <58743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58743#issuecomment-478866824
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to give a little bit more of the information I've found out about this when digging into it.

## GHC

The [GHC documentation](https://downloads.haskell.org/~ghc/8.6.4/docs/html/users_guide/packages.html#building-a-package-from-haskell-source) says the following about `library-for-ghci` and these `.o` files (paraphrased):

- To load a package foo, GHCi can load its `libHSfoo.a` library directly.
- However, it can also load a package in the form of a single pre-linked `HSfoo.o` file
- Loading the .o file is slightly quicker, but compiling it and keeping it around takes time and disk space.
- `.o` file is built by Cabal automatically; use `--disable-library-for-ghci` to disable it.

## Cabal

The cabal documentation seems to say that `--enable-library-for-ghci` is enabled by default:

https://github.com/haskell/cabal/blob/a21ae5e3c1590a14e36eed2aff534233eda1d589/Cabal/doc/nix-local-build.rst#L1513-L1528

However, the actual logic in cabal for deciding whether to pass this flag or not seems somewhat complicated.  I haven't done a deep dive into the cabal codebase, but from playing around with `cabal-install` it, it appears that `cabal new-build` passes `--disable-library-for-ghci` on the command line by default.

## Stack

As far as I can tell, `stack` also doesn't build the `HSfoo.o` file.
