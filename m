From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc801: cabal doesn't build
Date: Tue, 12 Apr 2016 15:08:24 +0000
Message-ID: <12726.c208953792@nixpkgs.nixlore.dev>
In-Reply-To: <12726@nixpkgs.nixlore.dev>
References: <12726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12726#issuecomment-208953792
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, it's broken again in staging for ghc8:
```
these derivations will be built:
  /nix/store/nilsw4ijnap6rqvpq7cbqs1xlf7cdip6-cabal-install-1.22.9.0.drv
building path(s) ‘/nix/store/z2drgr71z97q2s49b722q91w6lrscsx7-cabal-install-1.22.9.0’
setupCompilerEnvironmentPhase
Build with /nix/store/cb7hz3z81l6capm4g1qxw6bija7h2d6c-ghc-8.0.0.20160204.
unpacking sources
unpacking source archive /nix/store/cibqfwns27dpca4ihph8dm0s2p4h8bsn-cabal-install-1.22.9.0.tar.gz
source root is cabal-install-1.22.9.0
setting SOURCE_DATE_EPOCH to timestamp 1456949411 of file cabal-install-1.22.9.0/tests/UnitTests.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-cabal-install-1.22.9.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-cabal-install-1.22.9.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/z2drgr71z97q2s49b722q91w6lrscsx7-cabal-install-1.22.9.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-cabal-install-1.22.9.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/z2drgr71z97q2s49b722q91w6lrscsx7-cabal-install-1.22.9.0/lib/ghc-8.0.0.20160204/cabal-install-1.22.9.0 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
Configuring cabal-install-1.22.9.0...
Setup: Encountered missing dependencies:
Cabal >=1.22.2 && <1.23
builder for ‘/nix/store/nilsw4ijnap6rqvpq7cbqs1xlf7cdip6-cabal-install-1.22.9.0.drv’ failed with exit code 1
```
