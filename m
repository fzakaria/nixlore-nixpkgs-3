From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.gcc8 fails to build on unstable
Date: Thu, 20 Jun 2019 15:21:37 +0000
Message-ID: <63293.c504068828@nixpkgs.nixlore.dev>
In-Reply-To: <63293@nixpkgs.nixlore.dev>
References: <63293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63293#issuecomment-504068828
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will work:
```
let
  pkgs = import <nixpkgs> {
    overlays = [
      (self: super: {
        hello = super.hello.override {
          stdenv = super.overrideCC super.stdenv super.buildPackages.gcc8;
        };
      })
    ];
  };
in pkgs.pkgsStatic.hello
```
You need to use buildPackages when referring to the compiler. Unfortunately this is not usually done and we probably need a better way to make this more obvious.
