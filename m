From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Z3 package can't find libz3.dylib at run-time on Darwin
Date: Wed, 21 Sep 2016 06:31:45 +0000
Message-ID: <16357.c248523572@nixpkgs.nixlore.dev>
In-Reply-To: <16357@nixpkgs.nixlore.dev>
References: <16357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16357#issuecomment-248523572
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that my changes did not work. Even though it enables the library to compile it, the environment variable  DYLD_LIBRARY_PATH is needed when running the library too.

The example shows running without and with DYLD_LIBRARY_PATH pointing to z3:
```
$ nix-shell --expr "(import <nixpkgs> {}).haskellPackages.ghcWithPackages (p: [ p.z3 ])"

[nix-shell:~]$ ghci
GHCi, version 8.0.1: http://www.haskell.org/ghc/  :? for help
Prelude> import Z3.Base
Prelude Z3.Base> mkConfig
can't load .so/.DLL for: /nix/store/cirafgq3iid29ksgh0aycx09kkqnykr6-z3-4.1.0/lib/ghc-8.0.1/z3-4.1.0/libHSz3-4.1.0-KgyQuPAwO0AFVtoTtjqdwA-ghc8.0.1.dylib (dlopen(/nix/store/cirafgq3iid29ksgh0aycx09kkqnykr6-z3-4.1.0/lib/ghc-8.0.1/z3-4.1.0/libHSz3-4.1.0-KgyQuPAwO0AFVtoTtjqdwA-ghc8.0.1.dylib, 5): Library not loaded: libz3.dylib
  Referenced from: /nix/store/cirafgq3iid29ksgh0aycx09kkqnykr6-z3-4.1.0/lib/ghc-8.0.1/z3-4.1.0/libHSz3-4.1.0-KgyQuPAwO0AFVtoTtjqdwA-ghc8.0.1.dylib
  Reason: image not found)
Prelude Z3.Base>
Leaving GHCi.

[nix-shell:~]$ export DYLD_LIBRARY_PATH=/nix/store/09397r5xi2ynv2hmqy062frjj4bqmwl8-z3-4.4.1/lib

[nix-shell:~]$ ghci
GHCi, version 8.0.1: http://www.haskell.org/ghc/  :? for help
Prelude> import Z3.Base
Prelude Z3.Base> mkConfig
Prelude Z3.Base>
Leaving GHCi.
```
