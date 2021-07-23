From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Fri, 23 Jul 2021 20:22:32 +0000
Message-ID: <61575.c885894441@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-885894441
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj maybe you can help with this
When I'm putting the overlay expression in a nix repl (with toggled `enableIntegerSimple = false;`)

EDIT correct expression now:
```nix
nix-repl> nixpkgs = import <nixpkgs> { overlays = [ (self: super: { haskell = self.lib.recursiveUpdate super.haskell { compiler.ghc8104 = (super.haskell.compiler.ghc8104.override { enableRelocatedStaticLibs = true; enableIntegerSimple = false; enableShared = false; }).overrideAttrs (old: { preConfigure = '' ${old.preConfigure or ""} echo "GhcLibHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk echo "GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk ''; }); }; }) ]; }
```
was only to understand what is going on there.
This is just what `nixpkgs.haskell.compiler.ghc8104.override.__functionArgs` showed me
```nix
nix-repl> nixpkgs.haskell.compiler.ghc8104.override.__functionArgs
{ autoconf = false; automake = false; bash = false; bootPkgs = false; buildLlvmPackages = false; coreutils = false; disableLargeAddressSpace = true; enableDocs = true; enableHaddockProgram = true; enableIntegerSimple = true; enableProfiledLibs = true; enableRelocatedStaticLibs = true; enableShared = true; enableTerminfo = true; fetchpatch = false; fetchurl = false; ghcFlavour = true; gmp = false; lib = false; libffi = true; libiconv = true; llvmPackages = false; m4 = false; ncurses = false; perl = false; pkgsBuildTarget = false; python3 = false; sphinx = false; stdenv = false; targetPackages = false; useLLVM = true; }
```
 Is there a better handle to see `enableIntegerSimple = false;` applied as it would in the derivation ?
