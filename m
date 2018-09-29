From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package & docker is too big: 2.3G
Date: Sat, 29 Sep 2018 09:17:26 +0000
Message-ID: <47504.c425630409@nixpkgs.nixlore.dev>
In-Reply-To: <47504@nixpkgs.nixlore.dev>
References: <47504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47504#issuecomment-425630409
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a nice library function `justStaticExecutables` for getting quite small executables with very little effort,
```
{ pkgs ? import <nixpkgs> {} }:

let
  staticHello = pkgs.haskell.lib.justStaticExecutables pkgs.haskellPackages.hello;
in
  pkgs.dockerTools.buildImage {
    name = "helloworld";
    tag = "latest";
    config = {
      Cmd = [ "${staticHello}/bin/hello" ] ;
    };
  }
```
Note that it transforms an existing haskell package. This produces a 31.9MB image.
