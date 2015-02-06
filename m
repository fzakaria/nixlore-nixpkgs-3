From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideScope on haskell-ng packages only passes in Haskell package arguments
Date: Fri, 06 Feb 2015 19:55:49 +0000
Message-ID: <6192.c73301851@nixpkgs.nixlore.dev>
In-Reply-To: <6192@nixpkgs.nixlore.dev>
References: <6192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6192#issuecomment-73301851
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
let
  pkg = { mkDerivation, stdenv }: mkDerivation {
    pname = "foobar";
    version = "1.0";
    license = stdenv.lib.licenses.bsd3;
  };
  calledPackage = (import <nixpkgs> {}).haskellngPackages.callPackage pkg {};
in calledPackage.overrideScope (self: super: {
  mkDerivation = expr: super.mkDerivation (expr // {
    enableLibraryProfiling = true;
  });
})
```
```
$ nix-instantiate --eval test.nix
error: ‘pkg’ at /Users/joelteon/test.nix:2:9 called without required argument ‘stdenv’, at /Users/joelteon/.dev/nixpkgs-dev/lib/customisation.nix:58:12
```
