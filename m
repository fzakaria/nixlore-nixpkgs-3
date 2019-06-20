From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.gcc8 fails to build on unstable
Date: Thu, 20 Jun 2019 06:10:32 +0000
Message-ID: <63293.c503889738@nixpkgs.nixlore.dev>
In-Reply-To: <63293@nixpkgs.nixlore.dev>
References: <63293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63293#issuecomment-503889738
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer for the actual problem I can't "just use gcc8".

Lets assume we have a package that requires gcc8 to build:
```
let
  pkgs = import <nixpkgs> {
    overlays = [
      (self: super:
      {
      hello = super.hello.override {
        stdenv = super.overrideCC super.stdenv super.gcc8;
      };})
    ];
  };
in pkgs.hello
```
Building this works as expected: `nix-build minimal.nix` completes without error.
Changing the expression to return `pkgs.pkgsStatic.hello` breaks the build.

My understanding is that we get this build chain: `gcc` -> `pkgsStatic.gcc` -> `pkgsStatic.gcc8` while we actually want `gcc` -> `gcc8` -> `pkgsStatic.gcc8`.
