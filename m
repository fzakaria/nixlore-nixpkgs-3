From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.semigroups missing build dependencies
Date: Mon, 27 Jun 2016 02:48:01 +0000
Message-ID: <16542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16542
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in this patch:

https://github.com/NixOS/nixpkgs/commit/05cdb0f621240d7e5815ffdb3af814872eb4d6fd#diff-e4ed6fefa9564bfd27ee249e42e145e2

semigroups only depends on  [ base ] even though it should depend on a bunch of other libraries. As a result I get a build failure:
```
building path(s) ‘/nix/store/3dfxzyazk4zamrnzw1rpz3jzbn7mkmbx-semigroups-0.18.1’
setupCompilerEnvironmentPhase
Build with /nix/store/744p99ryvxaivs4v8nnwlpnn2hks2qj2-ghcjs-0.2.0.
unpacking sources
unpacking source archive /nix/store/rhybh1ilb1n4szwhzb4z5qc41k2l248k-semigroups-0.18.1.tar.gz
source root is semigroups-0.18.1
setting SOURCE_DATE_EPOCH to timestamp 1453843016 of file semigroups-0.18.1/src/Data/Semigroup/Generic.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/semigroups-0.18.1/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/_b/wj7ns2190gd3hbz9w0f3m17c0000gn/T/nix-build-semigroups-0.18.1.drv-0/package.conf.d -j8
[1 of 1] Compiling Main             ( Setup.lhs, /private/var/folders/_b/wj7ns2190gd3hbz9w0f3m17c0000gn/T/nix-build-semigroups-0.18.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/3dfxzyazk4zamrnzw1rpz3jzbn7mkmbx-semigroups-0.18.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/private/var/folders/_b/wj7ns2190gd3hbz9w0f3m17c0000gn/T/nix-build-semigroups-0.18.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --with-hsc2hs=/nix/store/mwa46vkw4rf6swnnicdabf5d4107hryg-ghc-7.10.3/bin/hsc2hs --ghcjs
Configuring semigroups-0.18.1...
Setup: At least the following dependencies are missing:
hashable >=1.1 && <1.3,
tagged >=0.4.4 && <1,
text >=0.10 && <2,
unordered-containers ==0.2.*
builder for ‘/nix/store/rzlnvp59j7icfb443xi8g7cl4m0bdknp-semigroups-0.18.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/7sll91j2dbk4gs1zhfc1hhvys6mpsl8k-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7sll91j2dbk4gs1zhfc1hhvys6mpsl8k-ghcjs-0.2.0.drv’ failed
/Users/stepcut/.nix-profile/bin/nix-shell: failed to build all dependencies

```
@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16542
