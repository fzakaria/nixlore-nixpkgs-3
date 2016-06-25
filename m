From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override core packages in ghc
Date: Sat, 25 Jun 2016 02:58:01 +0000
Message-ID: <3822.c228504747@nixpkgs.nixlore.dev>
In-Reply-To: <3822@nixpkgs.nixlore.dev>
References: <3822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3822#issuecomment-228504747
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to override next way
```
{ nixpkgs ? import <nixpkgs> { config.allowUnfree = true; }
, lts ? nixpkgs.haskell.packages.lts-5_15 }:

with nixpkgs;
with haskell.lib;

let

  lts = lts.override rec {
      ghc = (haskell.compiler.ghc7103.override {
              bootPkgs = haskell.packages.ghcHEAD; # to get Cabal-1.24.0.0
            };);

(. . .)
```
But got error:
```
checking version of ghc... 7.11.20151216
configure: error: 
     /nix/store/yfpr8kk92m7zdvqd9gs8zpdhn2dwczj2-ghc-7.11.20151216/bin/ghc is a development snapshot of GHC, version 7.11.20151216.
     Bootstrapping using this version of GHC is not supported, and may not
     work.  Use --enable-bootstrap-with-devel-snapshot to try it anyway,
     or --with-ghc to specify a different GHC to use.
builder for ‘/nix/store/bcqzgnr3lsi3kx9s6isisw0rnmxqb28s-ghc-7.10.3.drv’ failed with exit code 1
```
