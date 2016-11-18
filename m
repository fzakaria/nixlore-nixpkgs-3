From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell ReadArgs is broken (encountered when installing ihaskell)
Date: Fri, 18 Nov 2016 05:51:33 +0000
Message-ID: <20515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20515
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ihaskell can not be installed, due to a dependency ReadArgs failing to build.

### Steps to reproduce
```
$ nix-env -iA nixpkgs.ihaskell                                                                  [2/19241]
installing ‘ihaskell-with-packages’
these derivations will be built:
  /nix/store/jrbpx4fk2knhgrjl9dr3c9f2p7dsgmq2-ReadArgs-1.2.2.drv
  /nix/store/jxn2snmqmz3jp8k8bqqr30sv4yghwzvx-basic-prelude-0.6.1.drv
  /nix/store/0q9a8cnkdkp3212xkchhpyb9wqk1xiiw-classy-prelude-1.0.0.2.drv
  /nix/store/jbnixwy1w0p5vlw409xkbkhc6hj05idd-ghc-parser-0.1.8.0.drv
  /nix/store/x0vagcqfirypasjhkzylmlcnpgxqa2df-ipython-kernel-0.8.4.0.drv
  /nix/store/c62mcam8p4sx81rh8fmlmpk5slj733vi-ihaskell-0.8.4.0.drv
  /nix/store/8dj3zkcw461lwwwmmj2r8nbnsw5cyxp7-ihaskell-blaze-0.3.0.0.drv
  /nix/store/phykym4gyxm66k0vxg2sarkp5gbbsxw7-ihaskell-diagrams-0.3.1.0.drv
  /nix/store/vy184lpq2s2vzbx6g1ch7hj5wg96mcff-ihaskell-display-0.1.0.0.drv
  /nix/store/kj5x3zl3qn5dszdxj00g9ky1xpsysd3h-ghc-8.0.1.drv
  /nix/store/4fq2k49mkka3as02nckljxa8c284kzdl-ihaskell-notebook.drv
  /nix/store/5jp2p4a5rs2c1vaxsqk3c8xfdp2x8nks-ihaskell-with-packages.drv
building path(s) ‘/nix/store/89d00xsdy2d82xhr4wys66mf9q8wwd70-ReadArgs-1.2.2’
setupCompilerEnvironmentPhase
Build with /nix/store/drwd553m6nj8p7n7wnrvbbg7pspgxxhr-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/30kn0ypxsbyx5bm51gh84bnb3xvkrc0v-ReadArgs-1.2.2.tar.gz
source root is ReadArgs-1.2.2
setting SOURCE_DATE_EPOCH to timestamp 1415914098 of file ReadArgs-1.2.2/Setup.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/jpm/nix-build-ReadArgs-1.2.2.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/jpm/nix-build-ReadArgs-1.2.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/89d00xsdy2d82xhr4wys66mf9q8wwd70-ReadArgs-1.2.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/jpm/nix-build-ReadArgs-1.2.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/89d00xsdy2d82xhr4wys66mf9q8wwd70-ReadArgs-1.2.2/lib/ghc-8.0.1/ReadArgs-1.2.2 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring ReadArgs-1.2.2...
Setup: Encountered missing dependencies:
hspec >=1.3 && <2.1
builder for ‘/nix/store/jrbpx4fk2knhgrjl9dr3c9f2p7dsgmq2-ReadArgs-1.2.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/kj5x3zl3qn5dszdxj00g9ky1xpsysd3h-ghc-8.0.1.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/mhxn233fr43kvpxrkxb4cfb6cdma7kqa-ghc-parser-0.1.8.0’
killing process 17641
cannot build derivation ‘/nix/store/5jp2p4a5rs2c1vaxsqk3c8xfdp2x8nks-ihaskell-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/5jp2p4a5rs2c1vaxsqk3c8xfdp2x8nks-ihaskell-with-packages.drv’ failed
```
## Technical details

* System: Ubuntu 16.04
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre95548.8ef3eae"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20515
