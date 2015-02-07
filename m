From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideScope on haskell-ng packages only passes in Haskell package arguments
Date: Sat, 07 Feb 2015 11:20:38 +0000
Message-ID: <6192.c73360331@nixpkgs.nixlore.dev>
In-Reply-To: <6192@nixpkgs.nixlore.dev>
References: <6192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6192#issuecomment-73360331
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message

> called without required argument ‘stdenv’

seems to indicate a problem. :smile: This version works fine:
```
let
  nixpkgs = import <nixpkgs> {};
  pkg = { mkDerivation, stdenv, hsdns, Agda }: mkDerivation {
    pname = "foobar";
    version = "1.0";
    license = stdenv.lib.licenses.bsd3;
  };
  calledPackage = nixpkgs.haskellngPackages.callPackage pkg { inherit (nixpkgs) stdenv; };
in calledPackage.overrideScope (self: super: {
  mkDerivation = expr: super.mkDerivation (expr // {
    enableLibraryProfiling = true;
  });
})
```
