From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stm missing when building with ghcjs 8.4
Date: Fri, 13 Jul 2018 19:20:54 +0000
Message-ID: <43492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43492
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to build like this:

    nix-build '<nixpkgs>' -A haskell.packages.ghcjs84.StateVar

I get an error:
```
configureFlags: --verbose --prefix=/nix/store/kwa1i76qlifg4l0fh2mbrmmyy2dcsnl8-StateVar-1.1.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/z2qfsrj12n73md1h22qzyxraqsb2110a-StateVar-1.1.1.0-doc/share/doc/StateVar-1.1.1.0 --with-gcc=clang --package-db=/private/var/folders/_b/wj7ns2190gd3hbz9w0f3m17c0000gn/T/nix-build-StateVar-1.1.1.0.drv-4/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghcjs --extra-include-dirs=/nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2/include --extra-lib-dirs=/nix/store/cssxc3nfsvn3a88dsdjx0wr8wq61xv4v-libc++-5.0.2/lib --extra-include-dirs=/nix/store/610adibjkd5h07niii5q0si6kc6cgca1-libc++abi-5.0.2/include --extra-lib-dirs=/nix/store/610adibjkd5h07niii5q0si6kc6cgca1-libc++abi-5.0.2/lib --extra-include-dirs=/nix/store/ika0jc7pka2gp485jn4d6har92ycyrxb-compiler-rt-5.0.2-dev/include --extra-lib-dirs=/nix/store/gqlyb35j08c2rgy8ff5m5x7pd0znfk41-compiler-rt-5.0.2/lib --extra-framework-dirs=/nix/store/shgpngxlby2rw80wbacswld028b61cj7-CF-osx-10.10.5/Library/Frameworks
Using Parsec parser
Configuring StateVar-1.1.1.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
stm >=2.2.0.1 && <2.5
```
This package builds fine with ghcjs 8.2 and ghc 8.4.3. `stm` is listed as a build dependency in the `hackage-packages.nix` file. I believe the issue is that `stm` is bundled with the compiler in ghcjs 8.2 and ghc 8.4.3 but *not* ghcjs 8.4.3.

As a work around I copied the "stm" config in hackage-packages.nix to "stm_2_4_5_0" and modified `configuration-ghcjs.nix` to have the line

      stm = self.stm_2_4_5_0;

And I was able to build `StateVar`.

So in other versions of the compile the `stm = null` that is set in `configuration-common.nix` is fine, but for `ghcjs-84` it needs to be set to something other than null.

I could be wrong -- my understanding of how this works is hazy.

I should also note that my build has patches from the haskell-strict-deps branch at https://github.com/obsidiansystems/nixpkgs because with out those patches I was getting ARG_MAX errors on Darwin. But I expect this stm bug is an issue on the master branch as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43492
