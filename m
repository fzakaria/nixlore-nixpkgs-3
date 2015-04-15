From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added old stable nodejs v0.10.38
Date: Wed, 15 Apr 2015 12:44:53 +0000
Message-ID: <7145.c93375992@nixpkgs.nixlore.dev>
In-Reply-To: <7145@nixpkgs.nixlore.dev>
References: <7145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7145#issuecomment-93375992
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there is now an error when using the old stable package :(
Calling `nix-shell --pure dev-env.nix` causes this problem:
``` shell
error: attribute ‘interpreterName’ missing, at "/nix/store/gkv762zwaq9y6nwg8qvybdqlhkpw5gic-nixpkgs/pkgs/development/web/nodejs/build-node-package.nix":7:16
(use ‘--show-trace’ to show detailed location information)
```
where `dev-env.nix` looks like this:
``` nix
let
  pkgs    = import <nixpkgs> {};
  stdenv  = pkgs.stdenv;
  lib     = pkgs.lib;
  nodePackages = import "${pkgs.path}/pkgs/top-level/node-packages.nix" {
    inherit pkgs;
    inherit (pkgs) stdenv fetchurl fetchgit;
    nodejs = pkgs.nodejs-0_10;
    neededNatives = [
        pkgs.which
        pkgs.python
        pkgs.pkgconfig
      ] ++ pkgs.lib.optional pkgs.stdenv.isLinux pkgs.utillinux;
    self = nodePackages;
    generated = ./node-packages.nix;
  };

in rec {
  devEnv = stdenv.mkDerivation rec {
    name = "dev-env";
    version = "0.1";
    src = ./.;
    buildInputs = [
      pkgs.utillinux
      pkgs.python
      stdenv
      pkgs.nodejs-0_10
      nodePackages.bits
      nodePackages.chai
      nodePackages.mocha
      nodePackages.node-gyp
      nodePackages.coffee-script    
    ];
  };
} 
```
setting the `interpreterName` with
``` nix
pkgs.nodejs-0_10.interpreterName = "nodejs"; 
```
tells me, it's already set :(
``` shell
error: attribute ‘pkgs.nodejs-0_10.interpreterName’ at "/home/mk/dev/node-plc/dev-env-node-v0.10.nix":5:3 already defined at "/home/mk/dev/node-plc/dev-env-node-v0.10.nix":2:3
```
what can I do?
