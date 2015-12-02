From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems compiling with GHC API
Date: Wed, 02 Dec 2015 07:37:47 +0000
Message-ID: <11400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11400
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I followed the instructions on the Haskell wiki [GHC/As a library](https://wiki.haskell.org/GHC/As_a_library) to compile a Haskell file.

**Main.hs**
``` haskell
import GHC
import GHC.Paths ( libdir )
import DynFlags

main = 
    defaultErrorHandler defaultFatalMessager defaultFlushOut $ do
      runGhc (Just libdir) $ do
        dflags <- getSessionDynFlags
        setSessionDynFlags dflags
        target <- guessTarget "test.hs" Nothing
        setTargets [target]
        load LoadAllTargets
```
**test.hs**
``` haskell
main = putStrLn "hello"
```
**default.nix**
``` nix
{ pkgs ? import <nixpkgs> {} }:

let
  env = pkgs.haskellPackages.ghcWithPackages(p: with p; [
    ghc ghc-paths
  ]);

in pkgs.stdenv.mkDerivation {
  name = "foo";
  version = "0.0.1";
  src = ./.;
  buildInputs = [ env ];
  shellHook = ''
    export NIX_GHC="${env}/bin/ghc"
    export NIX_GHCPKG="${env}/bin/ghc-pkg"
    export NIX_GHC_DOCDIR="${env}/share/doc/ghc/html"
    export NIX_GHC_LIBDIR=$( $NIX_GHC --print-libdir )
  '';
}
```
I compile with `ghc -package ghc -package ghc-paths --make Main.hs`. When I execute `./Main`, I get the following linking error:
```
ld: warning: PIE disabled. Absolute addressing (perhaps -mdynamic-no-pic) not allowed in code signed PIE, but used in _szZ_info from test.o. To fix this warning, don't compile with -mdynamic-no-pic or link with -Wl,-no_pie
final section layout:
    __TEXT/__text addr=0x100000D40, size=0x00000206, fileOffset=0x00000D40, type=1
    __TEXT/__stubs addr=0x100000F46, size=0x0000001E, fileOffset=0x00000F46, type=28
    __TEXT/__stub_helper addr=0x100000F64, size=0x00000042, fileOffset=0x00000F64, type=32
    __TEXT/__const addr=0x100000FA8, size=0x0000000C, fileOffset=0x00000FA8, type=0
    __TEXT/__eh_frame addr=0x100000FB8, size=0x00000040, fileOffset=0x00000FB8, type=19
    __DATA/__program_vars addr=0x100001000, size=0x00000028, fileOffset=0x00001000, type=30
    __DATA/__got addr=0x100001028, size=0x00000010, fileOffset=0x00001028, type=29
    __DATA/__nl_symbol_ptr addr=0x100001038, size=0x00000010, fileOffset=0x00001038, type=29
    __DATA/__la_symbol_ptr addr=0x100001048, size=0x00000028, fileOffset=0x00001048, type=27
    __DATA/__const addr=0x100001070, size=0x00000028, fileOffset=0x00001070, type=0
    __DATA/__data addr=0x100001098, size=0x00000060, fileOffset=0x00001098, type=0
    __DATA/__common addr=0x1000010F8, size=0x00000020, fileOffset=0x00000000, type=25
ld: 32-bit RIP relative reference out of range (-4294970840 max is +/-4GB): from _szZ_info (0x100000D98) to _ghczmprim_GHCziCString_unpackCStringzh_closure@0x0004A460 (0x00000000) in '_szZ_info' from test.o for architecture x86_64
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```
If it helps, I use the Nix packagemanager on a Mac. I tried linking with the system installed clang linker and the nix provided clang linker, both didn't work. @peti, is this a nix related issue? Can someone reproduce?

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11400
