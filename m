From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env --install fails on installer ISO
Date: Tue, 28 Dec 2021 22:41:45 +0000
Message-ID: <87818.c1002309477@nixpkgs.nixlore.dev>
In-Reply-To: <87818@nixpkgs.nixlore.dev>
References: <87818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87818#issuecomment-1002309477
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this for my user account on a regular install: almost any ``nix-env`` command I run, I get:
```
error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer
```

How do I troubleshoot this?

The full trace:
```
nix-env -iA nixos.skim --show-trace

installing 'skim-0.9.4'
error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer

       … while evaluating the attribute 'args' of the derivation 'bootstrap-stage0-glibc-bootstrap'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/cc-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:109:19:

          108|              then null
          109|              else lib.makeOverridable (import ../../build-support/cc-wrapper) {
             |                   ^
          110|           name = "${name}-gcc-wrapper";

       … while evaluating the attribute 'cc.nativeTools'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/default.nix:170:14:

          169|
          170|       inherit cc hasCC;
             |              ^
          171|     }

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/bintools-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:13274:7:

        13273|     } @ extraArgs:
        13274|       callPackage ../build-support/bintools-wrapper (let self = {
             |       ^
        13275|     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;

       … while evaluating 'wrapBintoolsWith'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:13270:5:

        13269|   wrapBintoolsWith =
        13270|     { bintools
             |     ^
        13271|     , libc ? if stdenv.targetPlatform != stdenv.hostPlatform then libcCross else stdenv.cc.libc

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:14208:14:

        14207|   };
        14208|   binutils = wrapBintoolsWith {
             |              ^
        14209|     bintools = binutils-unwrapped;

       … while evaluating the attribute 'binutils'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:14208:3:

        14207|   };
        14208|   binutils = wrapBintoolsWith {
             |   ^
        14209|     bintools = binutils-unwrapped;

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/cc-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:109:19:

          108|              then null
          109|              else lib.makeOverridable (import ../../build-support/cc-wrapper) {
             |                   ^
          110|           name = "${name}-gcc-wrapper";

       … while evaluating the attribute 'cc.isGNU'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/default.nix:170:14:

          169|
          170|       inherit cc hasCC;
             |              ^
          171|     }

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/development/libraries/glibc/common.nix:35:1:

           34|
           35| { pname
             | ^
           36| , withLinuxHeaders ? false

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/development/libraries/glibc/default.nix:16:1:

           15|
           16| callPackage ./common.nix { inherit stdenv; } {
             | ^
           17|     pname = "glibc" + lib.optionalString withGd "-gd";

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/development/libraries/glibc/default.nix:1:1:

            1| { lib, stdenv, callPackage
             | ^
            2| , withLinuxHeaders ? true

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:16621:11:

        16620|
        16621|   glibc = callPackage ../development/libraries/glibc {
             |           ^
        16622|     stdenv = gccStdenv; # doesn't compile without gcc

       … while evaluating the attribute 'glibc'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:16621:3:

        16620|
        16621|   glibc = callPackage ../development/libraries/glibc {
             |   ^
        16622|     stdenv = gccStdenv; # doesn't compile without gcc

       … while evaluating 'getLibc'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:76:13:

           75|
           76|   getLibc = stage: stage.${localSystem.libc};
             |             ^
           77|

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:119:18:

          118|           isGNU = true;
          119|           libc = getLibc prevStage;
             |                  ^
          120|           inherit lib;

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/cc-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:109:19:

          108|              then null
          109|              else lib.makeOverridable (import ../../build-support/cc-wrapper) {
             |                   ^
          110|           name = "${name}-gcc-wrapper";

       … while evaluating the attribute 'cc.nativeTools'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/default.nix:170:14:

          169|
          170|       inherit cc hasCC;
             |              ^
          171|     }

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/cc-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:13253:7:

        13252|     } @ extraArgs:
        13253|       callPackage ../build-support/cc-wrapper (let self = {
             |       ^
        13254|     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;

       … while evaluating 'wrapCCWith'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:13239:5:

        13238|   wrapCCWith =
        13239|     { cc
             |     ^
        13240|     , # This should be the only bintools runtime dep with this sort of logic. The

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:13265:16:

        13264|
        13265|   wrapCC = cc: wrapCCWith {
             |                ^
        13266|     inherit cc;

       … while evaluating 'wrapCC'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:13265:12:

        13264|
        13265|   wrapCC = cc: wrapCCWith {
             |            ^
        13266|     inherit cc;

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:11998:20:

        11997|
        11998|   gcc10 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/10 {
             |                    ^
        11999|     inherit noSysDirs;

       … while evaluating 'addMetaAttrs'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/meta.nix:15:28:

           14|   */
           15|   addMetaAttrs = newAttrs: drv:
             |                            ^
           16|     drv // { meta = (drv.meta or {}) // newAttrs; };

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:11998:11:

        11997|
        11998|   gcc10 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/10 {
             |           ^
        11999|     inherit noSysDirs;

       … while evaluating the attribute 'gcc10'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:11998:3:

        11997|
        11998|   gcc10 = lowPrio (wrapCC (callPackage ../development/compilers/gcc/10 {
             |   ^
        11999|     inherit noSysDirs;

       … while evaluating the attribute 'gcc'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:11796:7:

        11795|     in {
        11796|       gcc = pkgs.${"gcc${numS}"};
             |       ^
        11797|       gccFun = callPackage (../development/compilers/gcc + "/${numS}");

       … while evaluating the attribute 'gcc-unwrapped.override'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/top-level/all-packages.nix:11799:3:

        11798|     }) gcc gccFun;
        11799|   gcc-unwrapped = gcc.cc;
             |   ^
        11800|

       … while evaluating the attribute 'gcc-unwrapped'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:309:7:

          308|       isl_0_20 = super.isl_0_20.override { stdenv = self.makeStaticLibraries self.stdenv; };
          309|       gcc-unwrapped = super.gcc-unwrapped.override {
             |       ^
          310|         isl = isl_0_20;

       … while evaluating anonymous lambda

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/cc-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:345:13:

          344|
          345|       gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
             |             ^
          346|         nativeTools = false;

       … while evaluating the attribute 'gcc'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/linux/default.nix:345:7:

          344|
          345|       gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
             |       ^
          346|         nativeTools = false;

       … while evaluating the attribute 'cc.isClang'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/default.nix:170:14:

          169|
          170|       inherit cc hasCC;
             |              ^
          171|     }

       … while evaluating 'optionalAttrs'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/attrsets.nix:356:25:

          355|   */
          356|   optionalAttrs = cond: as: if cond then as else {};
             |                         ^
          357|

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/development/compilers/rust/default.nix:73:12:

           72|         rustPlatform = bootRustPlatform;
           73|       } // lib.optionalAttrs (stdenv.cc.isClang && stdenv.hostPlatform == stdenv.buildPlatform) {
             |            ^
           74|         stdenv = llvmBootstrapForDarwin.stdenv;

       … while evaluating 'makeOverridable'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/development/compilers/rust/default.nix:63:15:

           62|       rustPlatform = makeRustPlatform self.buildRustPackages;
           63|       rustc = self.callPackage ./rustc.nix ({
             |               ^
           64|         version = rustcVersion;

       … while evaluating the attribute 'meta.platforms'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/build-support/rust/build-rust-package/default.nix:158:5:

          157|     # default to Rust's platforms
          158|     platforms = rustc.meta.platforms;
             |     ^
          159|   } // meta;

       … while evaluating 'hasUnsupportedPlatform'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/check-meta.nix:58:28:

           57|
           58|   hasUnsupportedPlatform = attrs:
             |                            ^
           59|     (!lib.lists.elem hostPlatform.system (attrs.meta.platforms or lib.platforms.all) ||

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/check-meta.nix:288:40:

          287|       { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
          288|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |                                        ^
          289|       { valid = false; reason = "unsupported"; errormsg = "is not supported on ‘${hostPlatform.system}’"; }

       … while evaluating 'checkValidity'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/check-meta.nix:275:19:

          274|   # Along with a boolean flag for each reason
          275|   checkValidity = attrs:
             |                   ^
          276|     {

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/check-meta.nix:299:18:

          298|   assertValidity = { meta, attrs }: let
          299|       validity = checkValidity attrs;
             |                  ^
          300|     in validity // {

       … while evaluating 'assertValidity'

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/check-meta.nix:298:20:

          297|
          298|   assertValidity = { meta, attrs }: let
             |                    ^
          299|       validity = checkValidity attrs;

       … from call site

       at /nix/store/q5m0zp3lsdvnsrsyq7k7w3in7gym2d1l-nixos-22.05pre341453.ac169ec6371/nixos/pkgs/stdenv/generic/make-derivation.nix:336:14:

          335|
          336|   validity = checkMeta { inherit meta attrs; };
             |              ^
          337|
```
