From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Fri, 29 Nov 2019 09:52:53 +0000
Message-ID: <71195.c559730498@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-559730498
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've given up on `rustc` as packaged in nixpkgs. I'm using this instead, copied and tweaked from an older version of nixpkgs:
``` diff
Only in rust/: 1_38_0.nix
Only in rust/: 1_39_0.nix
diff /Users/nicolas/nixpkgs/pkgs/development/compilers/rust/bootstrap.nix rust/bootstrap.nix
1c1
< { stdenv, fetchurl, callPackage, version, hashes }:
---
> { stdenv, fetchurl, callPackage }:
3a4,17
>   # Note: the version MUST be one version prior to the version we're
>   # building
>   version = "1.38.0";
> 
>   # fetch hashes by running `print-hashes.sh 1.38.0`
>   hashes = {
>    i686-unknown-linux-gnu = "41aed8a350e24a0cac1444ed99b3dd24a90bc581dd88cb420c6e547d6b5f57af";
>    x86_64-unknown-linux-gnu = "adda26b3f0609dbfbdc2019da4a20101879b9db2134fae322a4e863a069ec221";
>    armv7-unknown-linux-gnueabihf = "8b1bf1680a61a643d6b5c7a3b1a1ce88448652756395e20ba5846739cbd085c4";
>    aarch64-unknown-linux-gnu = "06afd6d525326cea95c3aa658aaa8542eab26f44235565bb16913ac9d12b7bda";
>    i686-apple-darwin = "cdbf2807774bed350a3af6f41d7f7dd7ceff28777cde310c3ba90033188eb2f8";
>    x86_64-apple-darwin = "bd301b78ddcd5d4553962b115e1dca5436dd3755ed323f86f4485769286a8a5a";
>   };
> 
diff /Users/nicolas/nixpkgs/pkgs/development/compilers/rust/default.nix rust/default.nix
1,6d0
< { rustcVersion
< , rustcSha256
< , bootstrapVersion
< , bootstrapHashes
< , selectRustPackage
< }:
12c6
< , pkgsBuildTarget, pkgsBuildBuild
---
> , path
19c13,14
<     buildRustPackage = callPackage ../../../build-support/rust {
---
>     # XXX: we should probably replace this with naersk
>     buildRustPackage = callPackage (path + /pkgs/build-support/rust) {
22c17
<       fetchcargo = buildPackages.callPackage ../../../build-support/rust/fetchcargo.nix {
---
>       fetchcargo = buildPackages.callPackage (path + /pkgs/build-support/rust/fetchcargo.nix) {
45,48c40
<     prebuilt = callPackage ./bootstrap.nix {
<       version = bootstrapVersion;
<       hashes = bootstrapHashes;
<     };
---
>     prebuilt = callPackage ./bootstrap.nix {};
55c47
<           (selectRustPackage buildPackages).packages.prebuilt);
---
>           buildPackages.rust.packages.prebuilt);
59c51
<       buildRustPackages = (selectRustPackage buildPackages).packages.stable;
---
>       buildRustPackages = buildPackages.rust.packages.stable;
63,65d54
<         version = rustcVersion;
<         sha256 = rustcSha256;
< 
70,72c59,61
<         pkgsBuildBuild = pkgsBuildBuild // { targetPackages.stdenv = llvmPackages_5.stdenv; };
<         pkgsBuildHost = pkgsBuildBuild // { targetPackages.stdenv = llvmPackages_5.stdenv; };
<         pkgsBuildTarget = pkgsBuildTarget // { targetPackages.stdenv = llvmPackages_5.stdenv; };
---
>         #pkgsBuildBuild = pkgsBuildBuild // { targetPackages.stdenv = llvmPackages_5.stdenv; };
>         #pkgsBuildHost = pkgsBuildBuild // { targetPackages.stdenv = llvmPackages_5.stdenv; };
>         #pkgsBuildTarget = pkgsBuildTarget // { targetPackages.stdenv = llvmPackages_5.stdenv; };
Common subdirectories: /Users/nicolas/nixpkgs/pkgs/development/compilers/rust/rls and rust/rls
diff /Users/nicolas/nixpkgs/pkgs/development/compilers/rust/rust-src.nix rust/rust-src.nix
9c9
<     rm -rf $out/{ci,doc,etc,grammar,llvm-project,llvm-emscripten,rtstartup,rustllvm,test,tools,vendor,stdarch}
---
>     rm -rf $out/{ci,doc,driver,etc,grammar,llvm,rt,rtstartup,rustllvm,test,tools,vendor}
diff /Users/nicolas/nixpkgs/pkgs/development/compilers/rust/rustc.nix rust/rustc.nix
1c1,2
< { stdenv, removeReferencesTo, pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget
---
> { stdenv, removeReferencesTo
> , lib
3c4
< , llvm_9, darwin, git, cmake, rustPlatform
---
> , llvm_8, llvmPackages_8, darwin, git, cmake, rustPlatform
7,8c8,12
< , version
< , sha256
---
> , pkgsStatic
> , pkgs
> , runCommand
> , musl
> , makeWrapper
10a15,23
> # We make some assumptions about the platform below, this is just a sanity
> # check
> assert
>   if stdenv.isLinux then
>     stdenv.buildPlatform.config == "x86_64-unknown-linux-gnu"
>   else
>     stdenv.buildPlatform.config == "x86_64-apple-darwin"
>   ;
> 
11a25,33
>   targets =
>     [
>       "${stdenv.buildPlatform.config}"
>       "wasm32-unknown-unknown"
>     ]
>     # on Linux we also build the musl target for fully static executables
>     ++ lib.optionals stdenv.isLinux [ "x86_64-unknown-linux-musl" ]
>     ;
>   host = stdenv.buildPlatform.config;
15,18d36
<   llvmSharedForBuild = pkgsBuildBuild.llvm_9.override { enableSharedLibraries = true; };
<   llvmSharedForHost = pkgsBuildHost.llvm_9.override { enableSharedLibraries = true; };
<   llvmSharedForTarget = pkgsBuildTarget.llvm_9.override { enableSharedLibraries = true; };
< 
20c38
<   llvmShared = llvm_9.override { enableSharedLibraries = true; };
---
>   llvmShared = llvm_8.override { enableSharedLibraries = true; };
23c41
<   inherit version;
---
>   version = "1.39.0";
27c45
<     inherit sha256;
---
>     sha256 = "0mwkc1bnil2cfyf6nglpvbn2y0zfbv44zfhsd5qg4c9rm6vgd8dl";
48c66
<     ++ optional stdenv.isDarwin "-rpath ${llvmSharedForHost}/lib";
---
>     ++ optional stdenv.isDarwin "-rpath ${llvmShared}/lib";
56,64c74,94
<     setBuild  = "--set=target.${stdenv.buildPlatform.config}";
<     setHost   = "--set=target.${stdenv.hostPlatform.config}";
<     setTarget = "--set=target.${stdenv.targetPlatform.config}";
<     ccForBuild  = "${pkgsBuildBuild.targetPackages.stdenv.cc}/bin/${pkgsBuildBuild.targetPackages.stdenv.cc.targetPrefix}cc";
<     cxxForBuild = "${pkgsBuildBuild.targetPackages.stdenv.cc}/bin/${pkgsBuildBuild.targetPackages.stdenv.cc.targetPrefix}c++";
<     ccForHost  = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}cc";
<     cxxForHost = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}c++";
<     ccForTarget  = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc";
<     cxxForTarget = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}c++";
---
>     ccForBuild  = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
>     cxxForBuild = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> 
>     # musl-enabled cc, used in linux builds
>     ccMusl  = "${pkgsStatic.stdenv.cc}/bin/${pkgsStatic.stdenv.cc.targetPrefix}cc";
>     cxxMusl = "${pkgsStatic.stdenv.cc}/bin/${pkgsStatic.stdenv.cc.targetPrefix}c++";
>     muslRoot =
>       # the musl-root requires a libunwind.a, so we provide one from llvm
>       # XXX: create ticket about libunwind.a from LLVM breaking because rustc
>       # doesn't link-in libstdc++
>       let libunwind = pkgsStatic.callPackage ../packages/libunwind.nix
>             { enableShared = false; };
>       in
>       runCommand "musl-root" {}
>     ''
>       mkdir -p $out
>       cp -r ${musl}/* $out
>       chmod +w $out/lib
>       cp ${libunwind}/lib/libunwind.a $out/lib/libunwind.a
>     '';
> 
73,86c103
<     "--target=${stdenv.targetPlatform.config}"
< 
<     "${setBuild}.cc=${ccForBuild}"
<     "${setHost}.cc=${ccForHost}"
<     "${setTarget}.cc=${ccForTarget}"
< 
<     "${setBuild}.linker=${ccForBuild}"
<     "${setHost}.linker=${ccForHost}"
<     "${setTarget}.linker=${ccForTarget}"
< 
<     "${setBuild}.cxx=${cxxForBuild}"
<     "${setHost}.cxx=${cxxForHost}"
<     "${setTarget}.cxx=${cxxForTarget}"
<   ] ++ optional (!withBundledLLVM) [
---
>     "--target=${lib.concatStringsSep "," targets}"
88,91c105,117
<     "${setBuild}.llvm-config=${llvmSharedForBuild}/bin/llvm-config"
<     "${setHost}.llvm-config=${llvmSharedForHost}/bin/llvm-config"
<     "${setTarget}.llvm-config=${llvmSharedForTarget}/bin/llvm-config"
<   ] ++ optional stdenv.isLinux [
---
>     "--set=target.${stdenv.buildPlatform.config}.llvm-config=${llvmShared}/bin/llvm-config"
>     ] ++ lib.optionals stdenv.isLinux
>     [
>     "--set=target.x86_64-unknown-linux-gnu.cc=${ccForBuild}"
>     "--set=target.x86_64-unknown-linux-gnu.linker=${ccForBuild}"
>     "--set=target.x86_64-unknown-linux-gnu.cxx=${cxxForBuild}"
> 
>     "--set=target.x86_64-unknown-linux-musl.cc=${ccMusl}"
>     "--set=target.x86_64-unknown-linux-musl.linker=${ccMusl}"
>     "--set=target.x86_64-unknown-linux-musl.cxx=${cxxMusl}"
>     "--set=target.x86_64-unknown-linux-musl.musl-root=${muslRoot}"
> 
> 
93c119,124
<   ];
---
>     ] ++ lib.optionals stdenv.isDarwin
>     [
>     "--set=target.x86_64-apple-darwin.cc=${ccForBuild}"
>     "--set=target.x86_64-apple-darwin.linker=${ccForBuild}"
>     "--set=target.x86_64-apple-darwin.cxx=${cxxForBuild}"
>     ];
125c156
<     which libffi removeReferencesTo pkgconfig
---
>     which libffi removeReferencesTo pkgconfig makeWrapper
136a168
>   # XXX: change path wrapping
138a171,176
> 
>     # rustdoc needs a cc
>     # we wrap it with a new PATH until 1.39:
>     # https://github.com/rust-lang/cargo/issues/7529
>     wrapProgram $out/bin/rustdoc \
>       --prefix PATH ":" "${stdenv.cc}/bin"
diff /Users/nicolas/nixpkgs/pkgs/development/compilers/rust/setup-hook.sh rust/setup-hook.sh
2c2
< if [[ -z ${IN_NIX_SHELL-} && -z ${CARGO_HOME-} ]]; then
---
> if [[ -z $IN_NIX_SHELL && -z $CARGO_HOME ]]; then

```
with libunwind:
``` nix
# We need libunwind-9.0.0 because earlier versions link c++ symbols we don't
# have to have to link to
{ fetchurl, stdenv, cmake, enableShared ? true }:
let
  version = "9.0.0";
  fetch = sha256: fetchurl {
    url = "https://releases.llvm.org/${version}/libunwind-${version}.src.tar.xz";
    inherit sha256;
  };
in
stdenv.mkDerivation rec {
  pname = "libunwind";
  inherit version;

  src = fetch "1chd1nz4bscrs6qa7p8sqgk5df86ll0frv0f451vhks2w44qsslp";

  nativeBuildInputs = [ cmake ];

  enableParallelBuilding = true;

  cmakeFlags = stdenv.lib.optional (!enableShared) "-DLIBUNWIND_ENABLE_SHARED=OFF";
}
```
Hope that helps, let me know if you have any questions.
