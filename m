From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: compdata-0.11 busted
Date: Wed, 29 Nov 2017 01:40:28 +0000
Message-ID: <32152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32152
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Package compdata-0.11 fails to build.

### Steps to reproduce
1. nix-shell -p "haskellPackages.ghc.withPackages (pkgs: [pkgs.compdata])"
2. Output:
```
building path(s) ‘/nix/store/anbiq2i2k0lmrm3mq8chb91rnp52nxa7-compdata-0.11-doc’, ‘/nix/store/g8y9ghiv8sjpg9hz9fycgg75smrdh4q0-compdata-0.11’
setupCompilerEnvironmentPhase
Build with /nix/store/xs0vhr0jlgksli9q4fd8rk2jgv32l4fl-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/26wjkdci8mfdxivrqkpzvi5305hcsraz-compdata-0.11.tar.gz
source root is compdata-0.11
setting SOURCE_DATE_EPOCH to timestamp 1493635469 of file compdata-0.11/testsuite/tests/Test/Utils.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/66/mnbrtvtn3vd_6cfjgyrxdc_80000gn/T/nix-build-compdata-0.11.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/66/mnbrtvtn3vd_6cfjgyrxdc_80000gn/T/nix-build-compdata-0.11.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/g8y9ghiv8sjpg9hz9fycgg75smrdh4q0-compdata-0.11 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/anbiq2i2k0lmrm3mq8chb91rnp52nxa7-compdata-0.11-doc/share/doc --with-gcc=clang --package-db=/private/var/folders/66/mnbrtvtn3vd_6cfjgyrxdc_80000gn/T/nix-build-compdata-0.11.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/1m1zvdz5975idkb8dc5yhzgyxxad5aqx-libc++-4.0.1/include --extra-lib-dirs=/nix/store/1m1zvdz5975idkb8dc5yhzgyxxad5aqx-libc++-4.0.1/lib
Configuring compdata-0.11...
Setup: Encountered missing dependencies:
QuickCheck >=2 && <2.9
builder for ‘/nix/store/vihbwqcl72dxdq9y6b6irlfby4sg3ism-compdata-0.11.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/691g3ikvrk0m6cidmcza4cgqi0xzdyzm-ghc-8.0.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/691g3ikvrk0m6cidmcza4cgqi0xzdyzm-ghc-8.0.2-with-packages.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.13`
 - channels(cbarrett): `"nixpkgs-18.03pre117623.29f4775103, darwin"`
 - channels(root): `"darwin, nixpkgs-17.09pre112229.e619ace733"`
 - nixpkgs: `/Users/cbarrett/Documents/Code/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32152
