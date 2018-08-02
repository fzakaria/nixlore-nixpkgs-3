From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Passthru deriver
Date: Thu, 02 Aug 2018 15:41:23 +0000
Message-ID: <44356.c409971803@nixpkgs.nixlore.dev>
In-Reply-To: <44356@nixpkgs.nixlore.dev>
References: <44356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44356#issuecomment-409971803
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work:

```
$ cat $(nix-store -r $(nix-build -E 'let pkgs = import ./. {}; drv = pkgs.haskellPackages.callHackage "scientific" "0.3.6.2" {}; in drv.deriver'))/default.nix
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
{ mkDerivation, base, binary, bytestring, containers, criterion
, deepseq, hashable, integer-gmp, integer-logarithms, primitive
, QuickCheck, smallcheck, stdenv, tasty, tasty-ant-xml, tasty-hunit
, tasty-quickcheck, tasty-smallcheck, text
}:
mkDerivation {
  pname = "scientific";
  version = "0.3.6.2";
  sha256 = "278d0afc87450254f8a76eab21b5583af63954efc9b74844a17a21a68013140f";
  libraryHaskellDepends = [
    base binary bytestring containers deepseq hashable integer-gmp
    integer-logarithms primitive text
  ];
  testHaskellDepends = [
    base binary bytestring QuickCheck smallcheck tasty tasty-ant-xml
    tasty-hunit tasty-quickcheck tasty-smallcheck text
  ];
  benchmarkHaskellDepends = [ base criterion ];
  homepage = "https://github.com/basvandijk/scientific";
  description = "Numbers represented using scientific notation";
  license = stdenv.lib.licenses.bsd3;
}
```
