From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should cabal.mkDerivation reset modification times?
Date: Tue, 26 Nov 2013 15:45:03 +0000
Message-ID: <1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1280
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of a stab in the dark, so bear with me. I'm trying to install `indexed-free` at the moment, which appears to incorrectly packed by the maintainer. When I try and `nix-build` it, I see the following output:
```
building /nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0
unpacking sources
unpacking source archive /nix/store/ig6sad3xx64c284dnlvy2b2rljy8sf2n-indexed-free-0.3.0.tar.gz
tar: indexed-free-0.3.0/Setup.hs: time stamp 2022-10-02 15:39:51 is 279245257.831154454 s in the future
tar: indexed-free-0.3.0/LICENSE: time stamp 2022-10-02 04:31:59 is 279205185.830811917 s in the future
tar: indexed-free-0.3.0/indexed-free.cabal: time stamp 2022-10-03 02:47:03 is 279285289.830739189 s in the future
tar: indexed-free-0.3.0/Control/MonadPlus/Indexed/Free.hs: time stamp 2022-10-01 17:25:03 is 279165169.830552026 s in the future
tar: indexed-free-0.3.0/Control/MonadPlus/Indexed: time stamp 2022-10-01 20:11:50 is 279175176.830515135 s in the future
tar: indexed-free-0.3.0/Control/MonadPlus: time stamp 2022-09-29 20:57:22 is 279005108.830497749 s in the future
tar: indexed-free-0.3.0/Control/Monad/Indexed/Free.hs: time stamp 2022-09-30 05:16:45 is 279035071.830398112 s in the future
tar: indexed-free-0.3.0/Control/Monad/Indexed/Trans/Free.hs: time stamp 2022-10-01 06:17:51 is 279125137.830292212 s in the future
tar: indexed-free-0.3.0/Control/Monad/Indexed/Trans: time stamp 2022-10-01 09:05:52 is 279135218.830250152 s in the future
tar: indexed-free-0.3.0/Control/Monad/Indexed/Free/Class.hs: time stamp 2022-09-30 16:24:03 is 279075109.830143956 s in the future
tar: indexed-free-0.3.0/Control/Monad/Indexed/Free: time stamp 2022-09-30 19:10:44 is 279085110.830058621 s in the future
tar: indexed-free-0.3.0/Control/Monad/Indexed: time stamp 2022-09-30 08:04:46 is 279045152.83003403 s in the future
tar: indexed-free-0.3.0/Control/Monad: time stamp 2022-09-29 09:49:19 is 278965025.830008772 s in the future
tar: indexed-free-0.3.0/Control: time stamp 2022-09-29 18:10:41 is 278995107.829983749 s in the future
tar: indexed-free-0.3.0: time stamp 2022-10-03 05:32:59 is 279295245.829958882 s in the future
source root is indexed-free-0.3.0
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, Setup.o )
Linking Setup ...
configure flags: --enable-split-objs --disable-library-profiling --disable-shared --disable-executable-dynamic --enable-tests 
Configuring indexed-free-0.3.0...
Dependency base ==4.*: using base-4.6.0.1
Dependency indexed <0.2: using indexed-0.1
Using Cabal-1.16.0 compiled by ghc-7.6
Using compiler: ghc-7.6.3
Using install prefix:
/nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0
Binaries installed in:
/nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0/bin
Libraries installed in:
/nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0/lib/ghc-7.6.3/indexed-free-0.3.0
Private binaries installed in:
/nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0/libexec
Data files installed in:
/nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0/share/indexed-free-0.3.0
Documentation installed in:
/nix/store/rqkikv14vsi5gi3bcxqb84v67a543xcq-haskell-indexed-free-ghc7.6.3-0.3.0/share/doc/indexed-free-0.3.0
No alex found
Using ar found on system at:
/nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
No ffihugs found
Using gcc version 4.6.3 found on system at:
/nix/store/imgyva7wqc81w91q1agfrqk77b827hqv-gcc-wrapper-4.6.3/bin/gcc
Using ghc version 7.6.3 found on system at:
/nix/store/8jahygmb98mpxzziwf3facnp3z3v1m2h-ghc-7.6.3-wrapper/bin/ghc
Using ghc-pkg version 7.6.3 found on system at:
/nix/store/8jahygmb98mpxzziwf3facnp3z3v1m2h-ghc-7.6.3-wrapper/bin/ghc-pkg
No greencard found
Using haddock version 2.13.2 found on system at:
/nix/store/p01hdsfn3hhkwynwa32zi2y01sch2pa7-ghc-7.6.3/bin/haddock
No happy found
No hmake found
Using hpc version 0.6 found on system at:
/nix/store/8jahygmb98mpxzziwf3facnp3z3v1m2h-ghc-7.6.3-wrapper/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/8jahygmb98mpxzziwf3facnp3z3v1m2h-ghc-7.6.3-wrapper/bin/hsc2hs
No hscolour found
No hugs found
No jhc found
Using ld found on system at:
/nix/store/imgyva7wqc81w91q1agfrqk77b827hqv-gcc-wrapper-4.6.3/bin/ld
No lhc found
No lhc-pkg found
No nhc98 found
No pkg-config found
Using ranlib found on system at:
/nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/ranlib
Using strip found on system at:
/nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/db7c4cg09100f927jw73qrg5nnvqpvc9-gnutar-1.26/bin/tar
No uhc found
building
./indexed-free.cabal has been changed. Re-configuring with most recently used
options. If this fails, please run configure manually.
Configuring indexed-free-0.3.0...
Building indexed-free-0.3.0...
Preprocessing library indexed-free-0.3.0...
[1 of 4] Compiling Control.Monad.Indexed.Free.Class ( Control/Monad/Indexed/Free/Class.hs, dist/build/Control/Monad/Indexed/Free/Class.o )
[2 of 4] Compiling Control.Monad.Indexed.Trans.Free ( Control/Monad/Indexed/Trans/Free.hs, dist/build/Control/Monad/Indexed/Trans/Free.o )
[3 of 4] Compiling Control.MonadPlus.Indexed.Free ( Control/MonadPlus/Indexed/Free.hs, dist/build/Control/MonadPlus/Indexed/Free.o )
[4 of 4] Compiling Control.Monad.Indexed.Free ( Control/Monad/Indexed/Free.hs, dist/build/Control/Monad/Indexed/Free.o )
In-place registering indexed-free-0.3.0...
./indexed-free.cabal has been changed. Re-configuring with most recently used
options. If this fails, please run configure manually.
Configuring indexed-free-0.3.0...
Setup: Use of GHC's environment variable GHC_PACKAGE_PATH is incompatible with
Cabal. Use the flag --package-db to specify a package database (it can be used
multiple times).
builder for `/nix/store/zxbq7chrr3c0r262ag8ba4axa427hfm3-haskell-indexed-free-ghc7.6.3-0.3.0.drv' failed with exit code 1
```
However, if I `jailbreak = true` on this expression, that has the effect of changing the modification timestamp on `indexed-free.cabal` and the build succeeds. I believe the above happens because the modification timestamp is in the future, so Cabal tries to automatically reconfigure at every step - including after we have set `GHC_PACKAGE_PATH`.

Should we change our builder to `touch` files to avoid this problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1280
