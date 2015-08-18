From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs does not build on NixOS unstable (15.08pre67312.2c933ad)
Date: Tue, 18 Aug 2015 21:37:51 +0000
Message-ID: <9328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9328
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the bound on the vector package may be incorrect?

```
$ nix-shell -p 'haskell.packages.ghcjs.ghcWithPackages (p: [])'
these derivations will be built:
  /nix/store/wk084kifljxxilxdyqdym33c6lkif8y7-ghcjs-0.1.0.drv
building path(s) ‘/nix/store/w1j9f6pd7mkzcqfk4ciwgkcdw0583zb0-ghcjs-0.1.0’
setupCompilerEnvironmentPhase
Build with /nix/store/ys8598yzg0sn6vad400v1mx4wr386hsl-ghc-7.10.2.
unpacking sources
unpacking source archive /nix/store/ksk11pj69wbdflms304180alvcb9ganf-ghcjs-fb1faa9
source root is ghcjs-fb1faa9
patching sources
applying patch /nix/store/52gz6wci2vws1x382rhp1qcmz00x6ssg-ghcjs.patch
patching file src-bin/Boot.hs
patching file src/Compiler/Info.hs
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-ghcjs-0.1.0.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-ghcjs-0.1.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/w1j9f6pd7mkzcqfk4ciwgkcdw0583zb0-ghcjs-0.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-ghcjs-0.1.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/w1j9f6pd7mkzcqfk4ciwgkcdw0583zb0-ghcjs-0.1.0/lib/ghc-7.10.2/ghcjs-0.1.0 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --extra-lib-dirs=/nix/store/5iy2yk0027dzm6scmgx0474abjpfd439-git-2.5.0/lib --extra-include-dirs=/nix/store/phjzdk4hzrq8ph6zl0rq12k6wyshsj3b-gnumake-4.1/include --extra-include-dirs=/nix/store/aailkayj61585da10f3bmv3dl3rj9539-libtool-2.4.6/include --extra-lib-dirs=/nix/store/aailkayj61585da10f3bmv3dl3rj9539-libtool-2.4.6/lib --extra-include-dirs=/nix/store/aj0ifdwsdgdzjamrrm54yh9bw7vj11dv-gmp-5.1.3/include --extra-lib-dirs=/nix/store/aj0ifdwsdgdzjamrrm54yh9bw7vj11dv-gmp-5.1.3/lib --extra-include-dirs=/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/include --extra-lib-dirs=/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib --extra-include-dirs=/nix/store/382smagkxjf7s6a4ixaggrypc2pzqmsz-nodejs-0.12.7/include --extra-lib-dirs=/nix/store/382smagkxjf7s6a4ixaggrypc2pzqmsz-nodejs-0.12.7/lib
Configuring ghcjs-0.1.0...
Setup: At least the following dependencies are missing:
vector ==0.10.*
builder for ‘/nix/store/wk084kifljxxilxdyqdym33c6lkif8y7-ghcjs-0.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/wk084kifljxxilxdyqdym33c6lkif8y7-ghcjs-0.1.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9328
