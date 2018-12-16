From: "Amar1729" <amar.paul16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] (wip) fb clang - compiler-rt not working yet
Date: Sun, 16 Dec 2018 21:23:59 +0000
Message-ID: <52408.patch.2f8800682baa@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408/commits/2f8800682baaa4650c9e8ff7dfa5bbb39e4e1aac
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/facebook-clang/default.nix | 128 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/facebook-clang/default.nix

diff --git a/pkgs/development/tools/analysis/facebook-clang/default.nix b/pkgs/development/tools/analysis/facebook-clang/default.nix
new file mode 100644
index 000000000000..e591d4849325
--- /dev/null
+++ b/pkgs/development/tools/analysis/facebook-clang/default.nix
@@ -0,0 +1,128 @@
+{ stdenv, fetchurl,
+# libs required to build clang
+cmake, ncurses, perl, python,
+# ocaml/opam support, libs for required opam packages
+ocaml, opam_1_2,
+infer-deps, zlib,
+#autoconf, automake, git, gnum4, pkgconfig, sqlite, which, zlib,
+# Darwin support
+xpc }:
+
+stdenv.mkDerivation rec {
+  name = "facebook-clang";
+  tag = "f31f7c9c28d8fb9b59c0dacc74a24e4bfe90a904";
+  version = "7.0";
+
+  # NOTE! this is just a dep of the facebook-clang-plugins project
+  src = fetchurl {
+    # this is the clang version used by infer v0.15.0 (8bda23fadcc51c6ed38a4c3a75be25a266e8f7b4)
+    url = "https://github.com/facebook/facebook-clang-plugins/raw/${tag}/clang/src/clang-${version}.tar.xz";
+    sha256 = "1fq7dkiksw1fhdxh401xqkbq3qzakkhy6i2myjr6drj37fhkgf19";
+  };
+
+  # the srcfile looks like a gzip so nix unpackPhase gets confused
+  unpackCmd = "tar -xf $src";
+
+  # want checks in overarching facebook-clang-plugins project
+  doCheck = false;
+  enableParallelBuilding = true;
+
+  # this needs to be built inside the directory to use hardcoded libc++
+  dontUseCmakeBuildDir = true;
+
+  cmakeDir = "../";
+
+  # per original setup.sh, stripping only on darwin (what to do on linux?)
+  stripDebugList = [ "bin" "lib" ];
+  stripDebugFlags = "-x";
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    #"-DCMAKE_C_FLAGS=$CFLAGS $CMAKE_C_FLAGS"
+    #"-DCMAKE_CXX_FLAGS=$CXXFLAGS $CMAKE_CXX_FLAGS"
+    "-DLLVM_ENABLE_ASSERTIONS=Off"
+    "-DLLVM_ENABLE_EH=On"
+    "-DLLVM_ENABLE_RTTI=On"
+    "-DLLVM_INCLUDE_DOCS=Off"
+    "-DLLVM_TARGETS_TO_BUILD=all"
+    # TODO: this is needed for infer (build? runtime?)
+    # but i can't get it to build w/out "impure path being linked":
+    # /usr/lib/crt1.o is being linked instead of nix glibc/lib/crt1.o
+    #"-DLLVM_BUILD_EXTERNAL_COMPILER_RT=On"
+  ]
+  ++ stdenv.lib.optionals stdenv.isDarwin [
+    "-DLLVM_ENABLE_LIBCXX=On"
+    #"-DCMAKE_SHARED_LINKER_FLAGS=$LDFLAGS $CMAKE_SHARED_LINKER_FLAGS"
+    "-DLLVM_BUILD_LLVM_DYLIB=On"
+  ]
+  ++ stdenv.lib.optionals stdenv.isLinux [
+    #"-DCMAKE_SHARED_LINKER_FLAGS=$LDFLAGS $CMAKE_SHARED_LINKER_FLAGS -lstdc++"
+    "-DCMAKE_SHARED_LINKER_FLAGS=-lstdc++"
+    "-DCMAKE_C_FLAGS=-s"
+    "-DCMAKE_CXX_FLAGS=-s"
+  ];
+
+  buildInputs = [
+    cmake
+    infer-deps
+    ncurses
+    perl
+    python
+    # include ocaml+opam so clang builds with opam support
+    ocaml
+    opam_1_2
+    zlib
+  ]
+  #++ stdenv.lib.optionals stdenv.isLinux [ gcc gcc_multi ]
+  ++ stdenv.lib.optionals stdenv.isDarwin [ xpc ]
+  ;
+
+  outputs = [ "out" ];
+
+  postUnpack = "
+    # setup opam stuff
+    export OPAMROOT=${infer-deps}/opam
+    export OPAM_BACKUP=${infer-deps}/opam.bak
+    export OCAML_VERSION='4.06.1+flambda'
+    export INFER_OPAM_SWITCH=infer-$OCAML_VERSION
+
+    # dumb hack: some opam operations need to write minor build files to opam repo
+    chmod u+w ${infer-deps}
+    # backup stays around if previous builds have failed: make sure to nuke it
+    [[ -d $OPAM_BACKUP ]] && (chmod -R u+w $OPAM_BACKUP && rm -rf $OPAM_BACKUP)
+    cp -r $OPAMROOT $OPAM_BACKUP
+    chmod -R u+w $OPAMROOT
+
+    eval $(SHELL=bash opam config env --switch=$INFER_OPAM_SWITCH)
+  ";
+
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      -G "Unix Makefiles"
+    )
+
+    mkdir -p build && cd build
+
+    # workaround install issue with ocaml llvm bindings and ocamldoc
+    mkdir -p docs/ocamldoc/html
+  '';
+  
+  #postBuild = "make ocaml_doc";
+
+  postInstall = "
+    # clean up opam build files
+    rm -rf $OPAMROOT
+    mv $OPAM_BACKUP $OPAMROOT
+  ";
+
+  meta = with stdenv.lib; {
+    description = "Custom clang for use with infer";
+    longDescription = ''
+        A custom-built clang to support plugins to clang-analyzer and clang-frontend
+    '';
+    homepage = "https://github.com/facebook/facebook-clang-plugins";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ amar1729 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7dbf50a00189..a6ea6907545f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6641,6 +6641,10 @@ in
 
   clang-analyzer = callPackage ../development/tools/analysis/clang-analyzer { };
 
+  facebook-clang = callPackage ../development/tools/analysis/facebook-clang {
+    inherit (darwin.apple_sdk.libs) xpc;
+  };
+
   #Use this instead of stdenv to build with clang
   clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
   clang-sierraHack-stdenv = overrideCC stdenv clang-sierraHack;
