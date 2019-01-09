From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript failing to build
Date: Wed, 09 Jan 2019 06:23:09 +0000
Message-ID: <53597.c452585573@nixpkgs.nixlore.dev>
In-Reply-To: <53597@nixpkgs.nixlore.dev>
References: <53597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53597#issuecomment-452585573
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following `shell.nix` fails to build because of `purescript` for already a while, against various commits:

```nix
let
pkgs = import (builtins.fetchGit {
  name = "nixpkgs-for-hacking-with-purescript";
  url = https://github.com/NixOS/nixpkgs.git;
  rev = "6e3eee833d7df11a82a6119760a7b1379a0c3ffe";
}) {}; #Unstable-small. Released on 2019-01-08 12:29:58
f = { stdenv, nodejs, buildEnv }:
  stdenv.mkDerivation rec {
    name = "env";

    # Mandatory boilerplate for buildable env
    env = buildEnv { name = name; paths = buildInputs; };
    builder = builtins.toFile "builder.sh" ''
      source $stdenv/setup; ln -s $env $out
    '';

    # Customizable development requirements
    buildInputs = [
      pkgs.psc-package
      pkgs.purescript
      pkgs.nodePackages.pulp
    ];

};

in pkgs.callPackage f {}
```
