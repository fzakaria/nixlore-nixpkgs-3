From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeglut/Haskell problem
Date: Fri, 22 Apr 2022 12:51:04 +0000
Message-ID: <32280.c1106483138@nixpkgs.nixlore.dev>
In-Reply-To: <32280@nixpkgs.nixlore.dev>
References: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280#issuecomment-1106483138
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billksun See https://github.com/NixOS/cabal2nix.

For example:

```
$ cabal2nix cabal://OpenGLRaw
{ mkDerivation, base, bytestring, containers, fixed, half, lib
, libGL, text, transformers
}:
mkDerivation {
  pname = "OpenGLRaw";
  version = "3.3.4.1";
  sha256 = "121abdea149ac74514efb2c1c1c319466757242d1b72a8bdf99d49535f06d31e";
  libraryHaskellDepends = [
    base bytestring containers fixed half text transformers
  ];
  librarySystemDepends = [ libGL ];
  homepage = "http://www.haskell.org/haskellwiki/Opengl";
  description = "A raw binding for the OpenGL graphics system";
  license = lib.licenses.bsd3;
}
```

See that it added `librarySystemDepends = [ libGL ];` which pulls in the right depencies.

So when you develop a package `foo.cabal`, move to your project directory and do `cabal2nix --shell foo.cabal > shell.nix`, and then enter `nix-shell`. In there, you have a development environment that includes all necessary dependencies, including system dependencies outside Haskell.
