From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odd `cabal configure` behavior in nix-shell breaks `cabal test`
Date: Sun, 31 Jan 2016 23:11:59 +0000
Message-ID: <12737.c177655324@nixpkgs.nixlore.dev>
In-Reply-To: <12737@nixpkgs.nixlore.dev>
References: <12737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12737#issuecomment-177655324
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 For completeness:
default.nix:
```
{ mkDerivation, alex, array, base, bytestring, containers
, exception-mtl, exception-transformers, filepath, happy
, haskell-src-meta, HUnit, mainland-pretty, mtl, srcloc, stdenv
, syb, symbol, template-haskell, test-framework
, test-framework-hunit
}:
mkDerivation {
  pname = "language-c-quote";
  version = "0.11.4";
  sha256 = "129afg8isyvcp5diq1lmk209rwql0npicb2yhx7vwpgb7m2xm52p";
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [
    array base bytestring containers exception-mtl
    exception-transformers filepath haskell-src-meta mainland-pretty
    mtl srcloc syb symbol template-haskell
  ];
  libraryToolDepends = [ alex happy ];
  executableHaskellDepends = [
    array base bytestring containers exception-mtl
    exception-transformers filepath haskell-src-meta mainland-pretty
    mtl srcloc syb symbol template-haskell
  ];
  executableToolDepends = [ alex happy ];
  testHaskellDepends = [
    base bytestring HUnit mainland-pretty srcloc symbol test-framework
    test-framework-hunit
  ];
  homepage = "http://www.cs.drexel.edu/~mainland/";
  description = "C/CUDA/OpenCL/Objective-C quasiquoting library";
  license = stdenv.lib.licenses.bsd3;
}
```
shell.nix:
```
with (import <nixpkgs> {}).pkgs;
(haskellPackages.callPackage ./. {}).env
```
