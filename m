From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add example on haskellPackages overlay
Date: Thu, 09 Aug 2018 13:06:18 +0000
Message-ID: <44718.c411750625@nixpkgs.nixlore.dev>
In-Reply-To: <44718@nixpkgs.nixlore.dev>
References: <44718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44718#issuecomment-411750625
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed running w/o overlay doesn't give the same result thanks. I now get
```
[ 7 of 12] Compiling CabalHelper.Shared.Common ( src/CabalHelper/Shared/Common.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Shared/Common.o )
[ 8 of 12] Compiling CabalHelper.Shared.InterfaceTypes ( src/CabalHelper/Shared/InterfaceTypes.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Shared/InterfaceTypes.o )
[ 9 of 12] Compiling CabalHelper.Shared.Sandbox ( src/CabalHelper/Shared/Sandbox.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Shared/Sandbox.o )
[10 of 12] Compiling Paths_cabal_helper ( dist/build/cabal-helper-wrapper/autogen/Paths_cabal_helper.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/Paths_cabal_helper.o )
[11 of 12] Compiling CabalHelper.Compiletime.Compile ( src/CabalHelper/Compiletime/Compile.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Compiletime/Compile.o )
[12 of 12] Compiling Main             ( src/CabalHelper/Compiletime/Wrapper.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/Main.o )

src/CabalHelper/Compiletime/Wrapper.hs:38:1: error:
    Could not find module ‘Distribution.PackageDescription.Parse’
    Perhaps you meant
      Distribution.PackageDescription.Parsec (from Cabal-2.2.0.1)
      Distribution.PackageDescription.Check (from Cabal-2.2.0.1)
      Distribution.PackageDescription.Quirks (from Cabal-2.2.0.1)
    Use -v to see a list of the files searched for.
   |
38 | import Distribution.PackageDescription.Parse (readPackageDescription)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

```
but I will probably manage something.

Still hoping for the manual to be updated. Might do it once I get more confident with haskell.
