From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda can't find standard library modules
Date: Wed, 05 Jun 2019 14:20:50 +0000
Message-ID: <62546.c499103882@nixpkgs.nixlore.dev>
In-Reply-To: <62546@nixpkgs.nixlore.dev>
References: <62546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62546#issuecomment-499103882
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a little look into this and agda seems to be in a bit of a mess. I managed to get hello world to work with the following `shell.nix`
```
{ pkgs ? import ./nixpkgs {} }:

with pkgs;

let
  pkg = agda.mkDerivation(self: {
    name = "MyPackage";
    buildDepends = [ pkgs.AgdaStdlib (pkgs.haskellPackages.ghcWithPackages ( p: [p.ieee]) ) ];
  });
in
  pkg.env
```
I agree this really isn't ideal and it really wasn't obvious that my compile wasn't working due to missing ghc packages. Ideally a ghc with the correct packages loaded would be fed into agda. A agdaWithPackages as suggested in #39318 would also be nice although that pr seems to have not much happening / have problems I don't really understand about interactive mode and emacs.

Sorry if this wasn't much help
