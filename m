From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs fails to build on master
Date: Sun, 17 May 2015 23:59:23 +0000
Message-ID: <7881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7881
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Build with /nix/store/cgddwzz9hkdgprvbymphv8yprc66zxk7-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/3r5nq87phg6414c69hpsg3ar6gih2bjr-ghcjs-d4322c2
source root is ghcjs-d4322c2
patching sources
applying patch /nix/store/52gz6wci2vws1x382rhp1qcmz00x6ssg-ghcjs.patch
patching file src-bin/Boot.hs
patching file src/Compiler/Info.hs
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-ghcjs-0.1.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-ghcjs-0.1.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/pv193bjn31xxs4jfwgnpfgynw3lvai7h-ghcjs-0.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-ghcjs-0.1.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/pv193bjn31xxs4jfwgnpfgynw3lvai7h-ghcjs-0.1.0/lib/ghc-7.10.1/ghcjs-0.1.0 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --extra-lib-dirs=/nix/store/kf1ll233h6yddqk53651g55l3anncx3h-git-2.4.1/lib --extra-include-dirs=/nix/store/q6qy68r2jn577lx43706zcxmf3dk4j87-gnumake-4.1/include --extra-include-dirs=/nix/store/jfxhwznhw4a5qk4b93jrqr11wfv02aw1-libtool-2.4.6/include --extra-lib-dirs=/nix/store/jfxhwznhw4a5qk4b93jrqr11wfv02aw1-libtool-2.4.6/lib --extra-include-dirs=/nix/store/wrwk289fryjq8c42nh5y1fi6lqrjsl16-gmp-5.1.3/include --extra-lib-dirs=/nix/store/wrwk289fryjq8c42nh5y1fi6lqrjsl16-gmp-5.1.3/lib --extra-include-dirs=/nix/store/c2zjp7bqmp5wvpkrpl7p7sfhxbdyfryy-glibc-2.21/include --extra-lib-dirs=/nix/store/c2zjp7bqmp5wvpkrpl7p7sfhxbdyfryy-glibc-2.21/lib --extra-include-dirs=/nix/store/an70qxr58scmac2w6phh0k3zjy6n0lya-nodejs-0.12.0/include --extra-lib-dirs=/nix/store/an70qxr58scmac2w6phh0k3zjy6n0lya-nodejs-0.12.0/lib
Configuring ghcjs-0.1.0...
Setup: At least the following dependencies are missing:
attoparsec ==0.12.*, lens >=4.0 && <4.10
builder for ‘/nix/store/rm1yp8lms71hm3a3lkha907k8v2lmncy-ghcjs-0.1.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mw3k20c09lkh7ab9ali4r1wjd3f22f3l-ghcjs-0.1.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mw3k20c09lkh7ab9ali4r1wjd3f22f3l-ghcjs-0.1.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
The attoparsec version in nixpkgs is 0.13 and lens is 4.10.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7881
