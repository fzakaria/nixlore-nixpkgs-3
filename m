From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Sat, 18 Apr 2020 08:15:15 +0000
Message-ID: <84573.c615736346@nixpkgs.nixlore.dev>
In-Reply-To: <84573@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#issuecomment-615736346
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, for some reason the patch does not apply during the build:
```
$ nix-build -A haskellPackages.darcs
these derivations will be built:
  /nix/store/6xv1ddbj7gw5i19cj8snnln23ar4v4vs-darcs-2.14.2.drv
building '/nix/store/6xv1ddbj7gw5i19cj8snnln23ar4v4vs-darcs-2.14.2.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/dflqgn35158dm3036k6a6ch3vymvq2w2-ghc-8.8.3.
unpacking sources
unpacking source archive /nix/store/1564cyp5ffgxph5vhsi5iph5vhsi5is6h058hkp7s-darcs-2.14.2.tar.gz
source root is darcs-2.14.2
setting SOURCE_DATE_EPOCH to timestamp 1548512091 of file darcs-2.14.2/tests/xmlschema.sh
patching sources
Replace Cabal file with edited version from mirror://hackage/darcs-2.14.2/revision/1.cabal.
applying patch /nix/store/kb47in7y970qsc2g6kszp327xvkiyv26-darcs-2.14.2-Compile-against-GHC-8.8.patch
patching file Setup.hs
patching file darcs.cabal
Hunk #1 FAILED at 112 (different line endings).
Hunk #2 FAILED at 380 (different line endings).
Hunk #3 FAILED at 401 (different line endings).
Hunk #4 FAILED at 442 (different line endings).
Hunk #5 FAILED at 499 (different line endings).
Hunk #6 FAILED at 517 (different line endings).
Hunk #7 FAILED at 526 (different line endings).
7 out of 7 hunks FAILED -- saving rejects to file darcs.cabal.rej
patching file src/Darcs/Patch/Depends.hs
patching file src/Darcs/Patch/Match.hs
patching file src/Darcs/Patch/PatchInfoAnd.hs
patching file src/Darcs/Patch/Prim/V1/Apply.hs
patching file src/Darcs/Patch/Prim/V1/Commute.hs
patching file src/Darcs/Repository/Diff.hs
patching file src/Darcs/Repository/Match.hs
patching file src/Darcs/Util/Tree/Monad.hs
builder for '/nix/store/6xv1ddbj7gw5i19cj8snnln23ar4v4vs-darcs-2.14.2.drv' failed with exit code 1
error: build of '/nix/store/6xv1ddbj7gw5i19cj8snnln23ar4v4vs-darcs-2.14.2.drv' failed
```

but outside, it applies cleanly:
```
$ tar xf /nix/store/1564cyp5ffgxph5vhsi5is6h058hkp7s-darcs-2.14.2.tar.gz
$ cd darcs-2.14.2
$ patch -p1 -i /nix/store/kb47in7y970qsc2g6kszp327xvkiyv26-darcs-2.14.2-Compile-against-GHC-8.8.patch
patching file Setup.hs
patching file darcs.cabal
patching file src/Darcs/Patch/Depends.hs
patching file src/Darcs/Patch/Match.hs
patching file src/Darcs/Patch/PatchInfoAnd.hs
patching file src/Darcs/Patch/Prim/V1/Apply.hs
patching file src/Darcs/Patch/Prim/V1/Commute.hs
patching file src/Darcs/Patch/ReadMonads.hs
patching file src/Darcs/Patch/V1/Commute.hs
patching file src/Darcs/Repository/Diff.hs
patching file src/Darcs/Repository/Match.hs
patching file src/Darcs/Util/Tree/Monad.hs
````
