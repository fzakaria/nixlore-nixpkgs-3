From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.download-curl needs to use a new revision
Date: Fri, 04 Nov 2016 00:22:53 +0000
Message-ID: <20141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20141
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.download-curl` no longer builds. This is a result of `tagsoup` being updated to 0.14 back in July (`641fc0e`). The revision-1 cabal file for `download-curl` specifies `< 0.14`. I persuaded one of the Hackage trustees to add a revision 2 today to take care of this, so I think someone just needs to regenerate the package list from Hackage.

I'm not sure why no-one's noticed this before. I have a project that depends on `download-curl`, but I hadn't tried to build it since July's `tagsoup` change.

### Steps to reproduce
```
$ nix-shell -p haskellPackages.download-curl
```
The output is:
```
these derivations will be built:
  /nix/store/4vgh2kj0y5vqi3fbi8h2ay0x7xxrwi94-download-curl-0.1.4.drv
building path(s) ‘/nix/store/aps99krpyzs1lli2dg6i5vmwvlk03jv2-download-curl-0.1.4’
setupCompilerEnvironmentPhase
Build with /nix/store/njls663z633511jlz0pf79v98az32x2n-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/gaq55pj3sijqa1iv6bi2zbj92k29s5mp-download-curl-0.1.4.tar.gz
source root is download-curl-0.1.4
setting SOURCE_DATE_EPOCH to timestamp 1331047344 of file download-curl-0.1.4/Setup.lhs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/download-curl-0.1.4/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-download-curl-0.1.4.drv-0/package.conf.d -j5 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-download-curl-0.1.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/aps99krpyzs1lli2dg6i5vmwvlk03jv2-download-curl-0.1.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-download-curl-0.1.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/aps99krpyzs1lli2dg6i5vmwvlk03jv2-download-curl-0.1.4/lib/ghc-8.0.1/download-curl-0.1.4 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring download-curl-0.1.4...
Setup: Encountered missing dependencies:
tagsoup >=0.8 && <0.14
builder for ‘/nix/store/4vgh2kj0y5vqi3fbi8h2ay0x7xxrwi94-download-curl-0.1.4.drv’ failed with exit code 1
error: build of ‘/nix/store/4vgh2kj0y5vqi3fbi8h2ay0x7xxrwi94-download-curl-0.1.4.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
## Technical details

* System: NixOS 16.09.909.238c7e0
* Nix version: 1.11.4
* Nixpkgs version: 16.09.909.238c7e0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20141
