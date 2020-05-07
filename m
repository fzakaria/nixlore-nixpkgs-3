From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDAB GammaRay package (WIP)
Date: Thu, 07 May 2020 08:57:33 +0000
Message-ID: <55682.c625124372@nixpkgs.nixlore.dev>
In-Reply-To: <55682@nixpkgs.nixlore.dev>
References: <55682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55682#issuecomment-625124372
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why I didn't post this here at least; this is how I run gammaray
```nix
#With a recent nixpkgs.
#If you run into errors like `Cannot mix incompatible Qt library (version 0x50c06) with this library (version 0x50c07)`, try a --pure shell
{ pkgs ? import <nixpkgs> {}
, fetchFromGitHub ? pkgs.fetchFromGitHub
, needsGLFix ? false #I needed this at some point but it seems fine now?
}:
let

  #Not sure why i need this, probably old nixpkgs thing - i need to parametrize this over qt versions
  nixGL = (import (fetchFromGitHub {
    owner = "guibou";
    repo = "nixGL";
    rev = "04a6b0833fbb46a0f7e83ab477599c5f3eb60564";
    sha256 = "0z1zafkb02sxng91nsx0gclc7n7sv3d5f23gp80s3mc07p22m1k5";
    }) { }).nixGLIntel;

  gammaray' = { mkDerivation, lib, fetchFromGitHub, cmake, qtbase }: mkDerivation {
    name = "Gammaray";
    src = fetchFromGitHub {
      owner = "KDAB";
      repo = "GammaRay";
      rev = "4245ead89ff7cdc613f69d1d6a9192a5b054695e"; #outdated now probably
      sha256 = "1wk6lsfflz00is33kncjh62c8w7c3gzj8898kakh58m5wbid9c9v";
      };
    buildInputs = [ qtbase ];
    nativeBuildInputs = [ cmake ]; 
    };

  gammaray = pkgs.libsForQt5.callPackage gammaray' {}; #TODO clarify docs
in {
  inherit gammaray nixGL pkgs;
  integrated =
    if needsGLFix
      then
        pkgs.runCommand "gammaray" { buildInputs = [ pkgs.makeWrapper ]; } ''
          makeWrapper ${nixGL}/bin/nixGLIntel $out/bin/gammaray \
            --add-flags "${gammaray}/bin/gammaray"
          ''
      else
        gammaray;
  }
```
