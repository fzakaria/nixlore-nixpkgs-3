From: "NickAger" <NickAger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Tue, 17 Feb 2015 08:33:10 +0000
Message-ID: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390
X-GitHub-Login: NickAger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install ghc-7.8.4 through NIX and then work with cabal to install Haskell packages. It looks like the installation doesn't leave cabal in a usable state.

1) followed the instructions at:
https://nixos.org/wiki/Nix_on_OS_X#Using_Nix_on_10.9_and_10.10
```
$ nix-env -i hello
...
$ hello
Hello, world!
```
-- all good so far!

2) then install Haskell:
```
$ nix-env -iA nixpkgs.haskellPackages.ghc nixpkgs.haskellPackages.cabalInstall_1_20_0_6
$ nix-env -iA nixpkgs.haskellPackages.haddock 
```
again no problem

3) Then followed the instructions here:
https://nixos.org/wiki/Haskell#Using_cabal_in_the_direct_installation_scenario

> Install the standard environment into the profile that contains cabal. This is probably prefered for a profile whose main purpose is for cabal usage
```
$  nix-env -f "<nixpkgs>" -iA pkgs.stdenv
```
appeared to work OK.

4) then tried to install some packages using cabal
```
$ cabal install aeson haskell-src-exts
Resolving dependencies...
Configuring dlist-0.7.1...
Configuring mtl-2.1.3.1...
Configuring primitive-0.5.4.0...
Configuring syb-0.4.4...
Configuring text-1.2.0.4...
Failed to install dlist-0.7.1
Build log ( /Users/nickager/.cabal/logs/dlist-0.7.1.log ):
Failed to install mtl-2.1.3.1
Build log ( /Users/nickager/.cabal/logs/mtl-2.1.3.1.log ):
Failed to install primitive-0.5.4.0
Build log ( /Users/nickager/.cabal/logs/primitive-0.5.4.0.log ):
Failed to install syb-0.4.4
Build log ( /Users/nickager/.cabal/logs/syb-0.4.4.log ):
Failed to install text-1.2.0.4
Build log ( /Users/nickager/.cabal/logs/text-1.2.0.4.log ):
cabal: Error: some packages failed to install:
aeson-0.8.0.2 depends on text-1.2.0.4 which failed to install.
attoparsec-0.12.1.2 depends on text-1.2.0.4 which failed to install.
cpphs-1.18.8 depends on text-1.2.0.4 which failed to install.
dlist-0.7.1 failed during the configure step. The exception was:
user error (
In file included from
/var/folders/lj/13hckkrj5c9bjygql9tcsn940000gn/T/ghc45306_0/ghc45306_4.c:1:0:


In file included from
/nix/store/sg1y8i67c2vrqc2irydi5kyyxsf95wi2-ghc-7.8.4/lib/ghc-7.8.4/include/Rts.h:30:0:


/nix/store/sg1y8i67c2vrqc2irydi5kyyxsf95wi2-ghc-7.8.4/lib/ghc-7.8.4/include/Stg.h:65:10:
fatal error: 'math.h' file not found
#include <math.h>
^
1 error generated.
)
hashable-1.2.3.1 depends on text-1.2.0.4 which failed to install.
haskell-src-exts-1.16.0.1 depends on text-1.2.0.4 which failed to install.
mtl-2.1.3.1 failed during the configure step. The exception was:
user error (
In file included from
/var/folders/lj/13hckkrj5c9bjygql9tcsn940000gn/T/ghc45315_0/ghc45315_4.c:1:0:


In file included from
/nix/store/sg1y8i67c2vrqc2irydi5kyyxsf95wi2-ghc-7.8.4/lib/ghc-7.8.4/include/Rts.h:30:0:


/nix/store/sg1y8i67c2vrqc2irydi5kyyxsf95wi2-ghc-7.8.4/lib/ghc-7.8.4/include/Stg.h:65:10:
fatal error: 'math.h' file not found
#include <math.h>
^
1 error generated.
)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6390
