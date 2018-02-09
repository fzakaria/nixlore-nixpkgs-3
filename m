From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs fails to build
Date: Fri, 09 Feb 2018 21:04:36 +0000
Message-ID: <34783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34783
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GHCJS doesn't compile, it hangs at the dependency `semigroups`:
```
installing 'ghcjs-0.2.0'
these derivations will be built:
[...]
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/9g6r044s7dcya8ah1f72x4j7c64p4p9z-system-filepath-0.4.14 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/jqyjhi63hrzgdqqiqwib89kf0gcgnb85-system-filepath-0.4.14-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-system-filepath-0.4.14.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/9g6r044s7dcya8ah1f72x4j7c64p4p9z-system-filepath-0.4.14/lib/ghc-7.10.3/system-filepath-0.4.14 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --disable-tests --extra-lib-dirs=/nix/store/ddg0a5z77y6c98490hpm7jnx04f5h9na-ncurses-6.0-20171125/lib --extra-lib-dirs=/nix/store/b13jslrp58nx88jzy1yv28ffh2qdnnh0-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/ddg0a5z77y6c98490hpm7jnx04f5h9na-ncurses-6.0-20171125/lib
Configuring system-filepath-0.4.14...
Setup: At least the following dependencies are missing:
semigroups >=0.11 && <0.19

builder for ‘/nix/store/3n0zx6slc27zf8kf6yi9xj5bzzmw6i76-system-filepath-0.4.14.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6vp59h2yr38iywx8lnpckrni6x9kfcjw-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6vp59h2yr38iywx8lnpckrni6x9kfcjw-ghcjs-0.2.0.drv’ failed
```
### Steps to reproduce

Go to a directory with nixpkgs at nixos-unstable. Run `nix-env -f . -iA haskell.compiler.ghcjs`.

## System details
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.1.39, NixOS, 18.03.git.5452697 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5732_fd10f6f2`
 - channels(root): `"nixos-18.03pre121670.4cbbecc85db"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34783
