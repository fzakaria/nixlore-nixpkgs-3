From: "yogsototh" <yogsototh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript fail to build on darwin
Date: Sat, 11 Aug 2018 16:59:51 +0000
Message-ID: <42833.c412288089@nixpkgs.nixlore.dev>
In-Reply-To: <42833@nixpkgs.nixlore.dev>
References: <42833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42833#issuecomment-412288089
X-GitHub-Login: yogsototh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've got another issue.

~~~
> nix-env -i purescript
...
[1 of 1] Compiling Main             ( Setup.hs, /private/tmp/nix-build-blaze-markup-0.8.2.1.drv-0/Main.o )
copying path '/nix/store/jq88mk8hvmfm9sh9z2mlpldp09nyw27w-adjunctions-4.4' from 'http://cache.nixos.org'...
Linking Setup ...
copying path '/nix/store/c3mkjjv8vhybh3031yl23h3krykxig3m-conduit-1.3.0.3' from 'http://cache.nixos.org'...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
Using Parsec parser
Configuring spdx-0.2.2.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
base >=4.2 && <4.11

builder for '/nix/store/80g54bpi9w7q68ndycc9skhqk2m0xgnh-spdx-0.2.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/gw38shlq2d1ssgafcz19240j0xykcqs3-purescript-0.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gw38shlq2d1ssgafcz19240j0xykcqs3-purescript-0.12.0.drv' failed
~~~

~~~
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(yaesposi): `"nixpkgs-18.09pre148461.bf1b50cbc8f"`
 - channels(root): `"nixpkgs-18.03pre129189.c2fbd472a4e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
~~~

I've got the same error when I run nix-shell with a pined version of nixpkgs.

~~~
> cat shell.nix
let
  redbot-ui-src = { outPath = ./.; name = "redbot-ui"; };
  unpinned = import <nixpkgs> {};
  pkgs = import (unpinned.fetchFromGitHub
         { owner = "NixOS";
           repo = "nixpkgs";
           rev = "40dea2488fec71f6224944c1b9dae280c2fcc2dc" ;
           sha256= "00v9szd3bkxn3ad9q45zlhkaidw9p7hdxab6hq2lnfvhxzgxyzgz";
           fetchSubmodules= true;
         }) {};
in
  pkgs.stdenv.mkDerivation {
    name = "redbot-ui";
    src = redbot-ui-src;
    buildInputs = [ pkgs.nodejs-10_x
                    pkgs.nodePackages.npm
                    pkgs.nodePackages.pulp
                    pkgs.psc-package
                    pkgs.purescript
                  ];
  }
~~~
