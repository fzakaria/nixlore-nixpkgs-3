From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build of haskellPackages.hatex-guide appears broken
Date: Thu, 15 Dec 2016 23:34:26 +0000
Message-ID: <21192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21192
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I get the following log when trying to build hatex-guide:
```
these derivations will be built:
  /nix/store/cpbcmp915d2yi97bswbhkvsnkxwj9cj2-hatex-guide-1.3.1.5.drv
  /nix/store/z32mj6vl29pwyvkqajb2450phms9c8p6-ghc-8.0.1-with-packages.drv
building path(s) ‘/nix/store/zbifinr8kha7xyb1f9a7hn1lb18f1vwh-hatex-guide-1.3.1.5’
setupCompilerEnvironmentPhase
Build with /nix/store/60c8dmd3i43hw7b8zjin1mmzb14s1h4f-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/mfswxn3q8z65dd4al8vdja6r8p68sdpd-hatex-guide-1.3.1.5.tar.gz
source root is hatex-guide-1.3.1.5
setting SOURCE_DATE_EPOCH to timestamp 1465394474 of file hatex-guide-1.3.1.5/Text/LaTeX/Guide/Auto.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hatex-guide-1.3.1.5.drv-0/package.conf.d -j4 -threaded
[1 of 4] Compiling Text.LaTeX.Guide.Syntax ( Text/LaTeX/Guide/Syntax.hs, /tmp/nix-build-hatex-guide-1.3.1.5.drv-0/Text/LaTeX/Guide/Syntax.o )
[2 of 4] Compiling Text.LaTeX.Guide.Info ( Text/LaTeX/Guide/Info.hs, /tmp/nix-build-hatex-guide-1.3.1.5.drv-0/Text/LaTeX/Guide/Info.o )
[3 of 4] Compiling Text.LaTeX.Guide.Update ( Text/LaTeX/Guide/Update.hs, /tmp/nix-build-hatex-guide-1.3.1.5.drv-0/Text/LaTeX/Guide/Update.o )
[4 of 4] Compiling Main             ( Setup.hs, /tmp/nix-build-hatex-guide-1.3.1.5.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/zbifinr8kha7xyb1f9a7hn1lb18f1vwh-hatex-guide-1.3.1.5 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-hatex-guide-1.3.1.5.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/zbifinr8kha7xyb1f9a7hn1lb18f1vwh-hatex-guide-1.3.1.5/lib/ghc-8.0.1/hatex-guide-1.3.1.5 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Updating 'src'...
Setup: /homeless-shelter: createDirectory: permission denied (Permission denied)
builder for ‘/nix/store/cpbcmp915d2yi97bswbhkvsnkxwj9cj2-hatex-guide-1.3.1.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/z32mj6vl29pwyvkqajb2450phms9c8p6-ghc-8.0.1-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/z32mj6vl29pwyvkqajb2450phms9c8p6-ghc-8.0.1-with-packages.drv’ failed
/home/siddharthist/.nix-profile/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce
 1. Attempt to install `haskellPackages.hatex-guide`

## Technical details

* System:
```
LSB Version:	:core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
tex/qual > lsb_release -a
LSB Version:	:core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID:	Fedora
Description:	Fedora release 24 (Twenty Four)
Release:	24
Codename:	TwentyFour
```
* Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.11.4
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"17.03pre96825.497e6d2"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21192
