From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Wed, 31 Oct 2018 04:14:31 +0000
Message-ID: <38552.c434555197@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-434555197
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is tricky to fix. You could override the buildPackages as well:
```
{ nixpkgs ? import <nixpkgs> {} }:

let
  stdenv = nixpkgs.overrideCC nixpkgs.stdenv nixpkgs.gcc48;
in
  {
    boost = nixpkgs.boost.override {
      inherit stdenv;
      buildPackages = nixpkgs.buildPackages // { inherit stdenv; };
    };
  }
```
But this is definitely awkward. The main issue is that we always give listed dependencies preference in the path. You could also force boost to add the compiler on top of buildPackages.stdenv.cc:
```
{ nixpkgs ? import <nixpkgs> {system="x86_64-linux";} }:

let
  stdenv = nixpkgs.overrideCC nixpkgs.stdenv nixpkgs.gcc48;
in
  {
    boost = (nixpkgs.boost.override {
      inherit stdenv;
    }).overrideAttrs (o: {
      nativeBuildInputs = [nixpkgs.gcc48] ++ o.nativeBuildInputs;
    });
  }
```
/cc @Ericson2314
