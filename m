From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to have Haskell executable (or test) depend on binary at runtime
Date: Sun, 24 Jul 2016 09:25:13 +0000
Message-ID: <17226.c234766993@nixpkgs.nixlore.dev>
In-Reply-To: <17226@nixpkgs.nixlore.dev>
References: <17226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17226#issuecomment-234766993
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
{ pkgs ? import <nixpkgs> {} }:

let
  inherit (pkgs) pstree;
  example = pkgs.haskellPackages.callPackage ./nix-haskell-example {};

in example.overrideDerivation (args: {
  propagatedBuildInputs = args.propagatedBuildInputs ++ [ pstree ];
})
```
Edit: You'll want to use `overrideDerivation`
