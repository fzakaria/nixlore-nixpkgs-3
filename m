From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build haskell callPackage results in `ghc: can't find a package database at`
Date: Mon, 19 Aug 2019 11:50:39 +0000
Message-ID: <62906.c522536054@nixpkgs.nixlore.dev>
In-Reply-To: <62906@nixpkgs.nixlore.dev>
References: <62906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62906#issuecomment-522536054
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who use both cabal and nix while developing, a possible nix-based solution is to not pass the `.ghc-environment-*` to the nix-build by using `nix-gitignore`:
```
{ pkgs ? import ./pinned-nixpkgs.nix {} }:
let
  gitignore = pkgs.nix-gitignore.gitignoreSource [] ./.;
in
pkgs.haskellPackages.callCabal2nix "PROJECT_NAME" gitignore {}
```
above a possible use within a `default.nix`.
