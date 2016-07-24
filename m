From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to have Haskell executable (or test) depend on binary at runtime
Date: Sun, 24 Jul 2016 09:39:18 +0000
Message-ID: <17226.c234767580@nixpkgs.nixlore.dev>
In-Reply-To: <17226@nixpkgs.nixlore.dev>
References: <17226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17226#issuecomment-234767580
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saving that example as `extended.nix` and modifying it to the following:
``` nix
{ pkgs ? import <nixpkgs> {} }:

let
  inherit (pkgs) haskell pstree;
  example = pkgs.haskellPackages.callPackage ./. {};

in haskell.lib.overrideCabal example (drv: {
  propagatedBuildInputs = [ pstree ];
})
```
And then running with:
``` command
$ nix-build -E 'with (import <nixpkgs> {}).pkgs; haskellPackages.callPackage ./extended.nix {}'
error: anonymous function at /nix/store/phqb57liyaqm9jxlawk47y3d97whq2bv-nixpkgs-16.09pre83147.df89584/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:5:1 called with unexpected argument ‘propagatedBuildInputs’, at /nix/store/phqb57liyaqm9jxlawk47y3d97whq2bv-nixpkgs-16.09pre83147.df89584/nixpkgs/pkgs/development/haskell-modules/lib.nix:6:25
```
