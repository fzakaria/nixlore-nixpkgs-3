From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Fri, 30 Aug 2019 11:43:29 +0000
Message-ID: <47415.c526570419@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-526570419
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@masaeedu, two answers.

First of all, `cabal2nix` will generate a nix expression where your cabal project depends on _other Haskell packages_. If only these dependencies need external libraries, you don't need anything to do, because `nix` takes care of that already.

If you want to know how to depend on external libraries _in your own project_, just have a look at what `cabal2nix` does to a package with external library dependencies:

```
$ cabal unpack OpenGLRaw
Downloading  OpenGLRaw-3.3.3.0
Downloaded   OpenGLRaw-3.3.3.0
Unpacking to OpenGLRaw-3.3.3.0/
$ cd OpenGLRaw-*
$ cabal2nix .
{ mkDerivation, base, bytestring, containers, fixed, half, libGL
, stdenv, text, transformers
}:
mkDerivation {
  pname = "OpenGLRaw";
  version = "3.3.3.0";
  src = ./.;
  libraryHaskellDepends = [
    base bytestring containers fixed half text transformers
  ];
  librarySystemDepends = [ libGL ];
  homepage = "http://www.haskell.org/haskellwiki/Opengl";
  description = "A raw binding for the OpenGL graphics system";
  license = stdenv.lib.licenses.bsd3;
}
```
The relevant list you're looking for is `librarySystemDepends`.
