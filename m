From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldWrapper tries to call non-existent binary when cross compiling
Date: Wed, 15 Jun 2016 22:31:01 +0000
Message-ID: <11834.c226339381@nixpkgs.nixlore.dev>
In-Reply-To: <11834@nixpkgs.nixlore.dev>
References: <11834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11834#issuecomment-226339381
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example clang cross toolchain I built:

``` nix
with import ../../../nixpkgs {};

let
  pkgsCross = import ../../../nixpkgs {
    inherit system;
    crossSystem = rec {
      config = "armv7-unknown-linux-musleabihf";
      arch = "arm";
      libc = "musl";
      gcc = {
        arch = "armv7-a";
        fpu = "neon";
        float = "hard";
      };
    };
  };

  libgcc = system.pkgsCross.libgcc.crossDrv;

  clang = callPackage ../../../nixpkgs/pkgs/build-support/cc-wrapper {
    cc = llvmPackages.clang-unwrapped;
    isClang = true;
    stdenv = llvmPackages.stdenv;
    libc = pkgsCross.muslCross;
    extraPackages = [ libgcc libcxx libcxxabi ];
    nativeTools = false;
    nativeLibc = false;
    binutils = pkgsCross.binutilsCross;
  };
  libcxxStdenv = overrideCC stdenv clang;
in

libcxxStdenv.mkDerivation rec {
  name = "bug";
  version = "0.0.1";

  src = ./.;

  CFLAGS = "-B${libgcc}/lib -target armv7-unknown-linux-musl-eabihf";

  phases = ["unpackPhase" "buildPhase" "installPhase"];

  installPhase = ''
    mkdir -p $out/bin
    cp hello $out/bin
  '';
}
```

You'll also need  #16217,  #15867, gcc6, this binutils patch (clang is surprisingly unflexible in specifying the linker to use, this commit hasn't landed yet https://github.com/llvm-mirror/clang/commit/635bc7fefc12cc1333ba6ec77e563b7c8af01265) and my libgcc hack

``` diff
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 80b5643..b969ab4 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -75,7 +75,11 @@ stdenv.mkDerivation rec {

   enableParallelBuilding = true;

-  postFixup = optionalString (cross == null) "ln -s $out/bin $dev/bin"; # tools needed for development
+  postFixup =
+    if cross == null then
+      "ln -s $out/bin $dev/bin" # tools needed for development
+    else
+      "ln -s $out/bin/${cross.config}-ld $out/bin/ld";

   meta = with stdenv.lib; {
     description = "Tools for manipulating binaries (linker, assembler, etc.)";
```

``` nix
{ stdenv, gcc, glibc, cross ? null, gccCrossStageFinal ? null }:

let
  arch = "x86_64-unknown-linux-gnu";

  path =
    if cross == null
    then "${gcc.cc}/lib/gcc/${arch}/${gcc.cc.version}"
    else "${gccCrossStageFinal.gcc}/lib/gcc/${cross.config}/${gccCrossStageFinal.gcc.version}";

  path-libgcc_s =
    if cross == null
    then "${glibc.out}"
    else "${gccCrossStageFinal.gcc}/${cross.config}";
in

stdenv.mkDerivation rec {
  name = "libgcc";

  buildCommand = ''
    mkdir -p "$out/lib"

    cp ${path}/libgcc.a $out/lib
    cp ${path}/crtbegin.o $out/lib
    cp ${path}/crtbeginS.o $out/lib
    cp ${path}/crtbeginT.o $out/lib
    cp ${path}/crtendS.o $out/lib
    cp ${path}/crtend.o $out/lib
    cp ${path}/crtfastmath.o $out/lib
    cp ${path}/libgcc_eh.a $out/lib

    cp ${path-libgcc_s}/lib/libgcc_s.so $out/lib/libgcc_s.so
    cp ${path-libgcc_s}/lib/libgcc_s.so.1 $out/lib/libgcc_s.so.1
  '';
}
```
