From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm packages and toolchain currently broken
Date: Wed, 28 Mar 2018 23:26:23 +0000
Message-ID: <38023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38023
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[elm-package-0.18](https://hydra.nixos.org/job/nixpkgs/trunk/elmPackages.elm-package.x86_64-linux) broke somewhere between evaluation [1441338](https://hydra.nixos.org/build/71390113) and [1442372](https://hydra.nixos.org/build/71559081).

This causes dependent packages (elm-repl, elm-make, elm-reactor, …) to not build as well.

### Steps to reproduce
```sh
nix-shell -p elmPackages.elm-repl
these derivations will be built:                                                                                
  /nix/store/wkwi2iqjaj01zfrs0hpwx7q3gx0bp7kr-http-client-0.4.31.2.drv
  /nix/store/3k1rm6nygdq1zlp8p3kyvmq2bn1h479a-http-client-tls-0.2.4.1.drv
  /nix/store/fxllgnk1s63l9qxw565z6n3p76bb2gny-elm-package-0.18.drv
  /nix/store/v9d61656w8723209sbanxhzryc4hhvrv-elm-make-0.18.drv
  /nix/store/sihwhj5vfil80jai0cmyf6hzlw60ja65-elm-repl-0.18.drv
these paths will be fetched (20.03 MiB download, 146.93 MiB unpacked):
  /nix/store/4xq5mc9j6fy2cvhj92j25rw1ys00614f-bytestring-trie-0.2.4.1-doc
  /nix/store/6bdjxj06m068g4d22i4k6s1ka3ph6ma5-elm-compiler-0.18
  /nix/store/ivwmhmiq6rsbz3wmspy75v4w1waclgkk-http-parser-2.8.0
  /nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14
  /nix/store/wb3xdc2za8wgdl4wbg6xfp3xfg7s44cz-bytestring-trie-0.2.4.1
  /nix/store/x9km15nyhszhqqxwn2jqyi4l23rzfa82-nodejs-6.13.1
copying path '/nix/store/6bdjxj06m068g4d22i4k6s1ka3ph6ma5-elm-compiler-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/4xq5mc9j6fy2cvhj92j25rw1ys00614f-bytestring-trie-0.2.4.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/ivwmhmiq6rsbz3wmspy75v4w1waclgkk-http-parser-2.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14' from 'https://cache.nixos.org'...
building '/nix/store/wkwi2iqjaj01zfrs0hpwx7q3gx0bp7kr-http-client-0.4.31.2.drv'...
copying path '/nix/store/wb3xdc2za8wgdl4wbg6xfp3xfg7s44cz-bytestring-trie-0.2.4.1' from 'https://cache.nixos.org'...
setupCompilerEnvironmentPhase
Build with /nix/store/9dryvbj69glmvss1z2vr634ia2664f49-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/b0gmd9bcfzb2lx1r0f3gq2xny9gm0wg1-http-client-0.4.31.2.tar.gz
source root is http-client-0.4.31.2
setting SOURCE_DATE_EPOCH to timestamp 1479883358 of file http-client-0.4.31.2/test/Spec.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
copying path '/nix/store/x9km15nyhszhqqxwn2jqyi4l23rzfa82-nodejs-6.13.1' from 'https://cache.nixos.org'...
configuring
configureFlags: --verbose --prefix=/nix/store/3yfcnrsvnfphklj90vpjz6mw5n1y9cg3-http-client-0.4.31.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/86w5zvfz8s44k0wf4fdh27cp1ib2ln1d-http-client-0.4.31.2-doc/share/doc --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7fd1hqfrw1w0csfiv3sic09dhcszgbcc-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib
Configuring http-client-0.4.31.2...
Setup: Encountered missing dependencies:
base64-bytestring ==1.0.*
builder for '/nix/store/wkwi2iqjaj01zfrs0hpwx7q3gx0bp7kr-http-client-0.4.31.2.drv' failed with exit code 1
cannot build derivation '/nix/store/fxllgnk1s63l9qxw565z6n3p76bb2gny-elm-package-0.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sihwhj5vfil80jai0cmyf6hzlw60ja65-elm-repl-0.18.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sihwhj5vfil80jai0cmyf6hzlw60ja65-elm-repl-0.18.drv' failed
```
with nixpkgs pointing to `master` branch (0e6ee9d2d814ca9dc0b48e6c15fa77dce19038ee). `nixos-18.03` seems to be fine.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.18, NixOS, 18.09.git.0cc868a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - channels(flokli): `"nixpkgs-unstable-18.03pre123927.5be70c39f3e, nixpkgs-18.03pre123927.5be70c39f3e, nixos-18.03pre123927.5be70c39f3e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

/cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38023
