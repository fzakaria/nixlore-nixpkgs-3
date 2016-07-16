From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Haskell] Handle custom setup dependencies
Date: Sat, 16 Jul 2016 00:28:47 +0000
Message-ID: <16998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16998
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: my understanding of the issue might be wrong, in which case sorry for the noise.
## Issue description

Haskell packages which rely on a custom `Setup.hs` to build (`build-type: Custom` in cabal file) may depend on non-haskell libraries. It seems that current haskell derivations cannot specify such dependencies: though there is the `libraryPkgconfigDepends` attribute, it isn't taken into account when executing `Setup.hs`. As far as I checked, there is no such thing as a `setupPkgconfigDepends` attribute.
### Steps to reproduce

`gi-cairo` is a good example:

``` bash
> cabal unpack gi-cairo-1.0.3
```

Then setup a local nix derivation using cabal2nix [as explained in the manual](https://nixos.org/nixpkgs/manual/#how-to-build-a-stand-alone-project) (I've observed the issue with both GHC 7.10.3 and 8.0.1). Due to https://github.com/NixOS/cabal2nix/issues/235, you might need to fix the derivation so that in the end it looks like this:

``` nix
{ mkDerivation, base, bytestring, cairo, containers
, gobjectIntrospection, haskell-gi, haskell-gi-base, stdenv, text
, transformers
}:
mkDerivation {
  pname = "gi-cairo";
  version = "1.0.3";
  src = ./.;
  libraryHaskellDepends = [
    base bytestring containers haskell-gi haskell-gi-base text
    transformers
  ];
  libraryPkgconfigDepends = [ cairo gobjectIntrospection ];
  preConfigure = "export HASKELL_GI_GIR_SEARCH_PATH=${gobjectIntrospection.dev}/share/gir-1.0";
  homepage = "https://github.com/haskell-gi/haskell-gi";
  description = "Cairo bindings";
  license = stdenv.lib.licenses.lgpl21;
}
```

Then try and build it with `nix-build`, it should fail with the following error:

```
** (process:32612): WARNING **: Failed to load shared library 'libcairo-gobject.so.2' referenced by the typelib: libcairo-gobject.so.2: cannot open shared object file: No such file or directory
Could not resolve symbol "cairo_gobject_context_get_type" in namespace "cairo"
CallStack (from HasCallStack):
error, called at lib/Data/GI/CodeGen/LibGIRepository.hs:136:8 in
haskell-gi-0.18-8aZS3litRp8ES1uGR3vsBU:Data.GI.CodeGen.LibGIRepository
builder for ‘/nix/store/793gqnz12k94wxsqjvywn7xjalahvgp7-gi-cairo-1.0.3.drv’ failed with exit code 1
```
## Technical details
- System: NixOS 16.09.git.af25e01 (Flounder)
- Nix version: 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16998
