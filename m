From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] added cmtk
Date: Tue, 15 Jan 2019 23:17:12 +0000
Message-ID: <54016.patch.b5b25f0ce0c7@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/b5b25f0ce0c76c4a840271f087ed679f5869ffa2
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/cmtk/default.nix          |  22 ++
 .../0001.1-use-system-utf8proc.patch          |  29 ---
 .../0002-use-system-suitesparse.patch         |  25 --
 .../compilers/julia-mkl/0004-hardened.patch   |  25 --
 pkgs/development/compilers/julia-mkl/1.0.nix  |   6 -
 .../compilers/julia-mkl/default.nix           |   6 -
 .../compilers/julia-mkl/shared.nix            | 244 ------------------
 .../compilers/julia-packages/chrootenv.nix    |  65 -----
 .../compilers/julia-packages/default.nix      |  25 --
 .../compilers/julia-packages/julia.nix        |  24 --
 pkgs/top-level/all-packages.nix               |  14 +-
 11 files changed, 24 insertions(+), 461 deletions(-)
 create mode 100644 pkgs/applications/science/biology/cmtk/default.nix
 delete mode 100644 pkgs/development/compilers/julia-mkl/0001.1-use-system-utf8proc.patch
 delete mode 100644 pkgs/development/compilers/julia-mkl/0002-use-system-suitesparse.patch
 delete mode 100644 pkgs/development/compilers/julia-mkl/0004-hardened.patch
 delete mode 100644 pkgs/development/compilers/julia-mkl/1.0.nix
 delete mode 100644 pkgs/development/compilers/julia-mkl/default.nix
 delete mode 100644 pkgs/development/compilers/julia-mkl/shared.nix
 delete mode 100644 pkgs/development/compilers/julia-packages/chrootenv.nix
 delete mode 100644 pkgs/development/compilers/julia-packages/default.nix
 delete mode 100644 pkgs/development/compilers/julia-packages/julia.nix

diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
new file mode 100644
index 000000000000..d3d202f7d0cf
--- /dev/null
+++ b/pkgs/applications/science/biology/cmtk/default.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchurl, cmake}:
+
+stdenv.mkDerivation {
+  name = "cmtk-3.3.1";
+
+  src = fetchurl {
+    name = "cmtk-source.tar.gz";
+    url = "https://www.nitrc.org/frs/download.php/8198/CMTK-3.3.1-Source.tar.gz//?i_agree=1&download_now=1";
+    sha256 = "1nmsga9m7vcc4y4a6zl53ra3mwlgjwdgsq1j291awkn7zr1az6qs";
+  };
+
+  buildInputs = [cmake];
+
+  meta = {
+    description     = "Computational Morphometry Toolkit ";
+    longDescription = ''A software toolkit for computational morphometry of
+      biomedical images, CMTK comprises a set of command line tools and a
+      back-end general-purpose library for processing and I/O.'';
+    license     = licenses.gpl3;
+    homepage    = https://www.nitrc.org/projects/cmtk/;
+  };
+}
diff --git a/pkgs/development/compilers/julia-mkl/0001.1-use-system-utf8proc.patch b/pkgs/development/compilers/julia-mkl/0001.1-use-system-utf8proc.patch
deleted file mode 100644
index be4391399f55..000000000000
--- a/pkgs/development/compilers/julia-mkl/0001.1-use-system-utf8proc.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 54a66b5728ec98f44a1768f064509be4fd3f2ef6 Mon Sep 17 00:00:00 2001
-From: Thomas Tuegel <ttuegel@gmail.com>
-Date: Sat, 10 Oct 2015 13:09:48 -0500
-Subject: [PATCH 1/3] use system utf8proc
-
----
- src/flisp/Makefile | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/src/flisp/Makefile b/src/flisp/Makefile
-index bec8624..5437b5c 100644
---- a/src/flisp/Makefile
-+++ b/src/flisp/Makefile
-@@ -24,9 +24,9 @@ DOBJS = $(SRCS:%.c=$(BUILDDIR)/%.dbg.obj)
- LLTDIR := ../support
- LLT_release := $(BUILDDIR)/$(LLTDIR)/libsupport.a
- LLT_debug := $(BUILDDIR)/$(LLTDIR)/libsupport-debug.a
--LIBFILES_release := $(LLT_release) $(LIBUV) $(LIBUTF8PROC)
--LIBFILES_debug := $(LLT_debug) $(LIBUV) $(LIBUTF8PROC)
--LIBS :=
-+LIBFILES_release := $(LLT_release) $(LIBUV)
-+LIBFILES_debug := $(LLT_debug) $(LIBUV)
-+LIBS := $(LIBUTF8PROC)
- ifneq ($(OS),WINNT)
- LIBS += -lpthread
- endif
--- 
-2.5.2
-
diff --git a/pkgs/development/compilers/julia-mkl/0002-use-system-suitesparse.patch b/pkgs/development/compilers/julia-mkl/0002-use-system-suitesparse.patch
deleted file mode 100644
index 17f49ad5ca9f..000000000000
--- a/pkgs/development/compilers/julia-mkl/0002-use-system-suitesparse.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From e2b0ed6664fe4adfd0f9ce8fa14732d47b30ab5c Mon Sep 17 00:00:00 2001
-From: Thomas Tuegel <ttuegel@gmail.com>
-Date: Sat, 10 Oct 2015 16:18:53 -0500
-Subject: [PATCH 2/3] use system suitesparse
-
----
- base/sparse/cholmod.jl | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/base/sparse/cholmod.jl b/base/sparse/cholmod.jl
-index ec7e980..f834cc1 100644
---- a/base/sparse/cholmod.jl
-+++ b/base/sparse/cholmod.jl
-@@ -151,7 +151,7 @@ function __init__()
- 
-         # Register gc tracked allocator if CHOLMOD is new enough
-         if current_version >= v"3.0.0"
--            cnfg = cglobal((:SuiteSparse_config, :libsuitesparseconfig), Ptr{Void})
-+            cnfg = cglobal((:SuiteSparse_config, :libsuitesparse), Ptr{Void})
-             unsafe_store!(cnfg, cglobal(:jl_malloc, Ptr{Void}), 1)
-             unsafe_store!(cnfg, cglobal(:jl_calloc, Ptr{Void}), 2)
-             unsafe_store!(cnfg, cglobal(:jl_realloc, Ptr{Void}), 3)
--- 
-2.5.2
-
diff --git a/pkgs/development/compilers/julia-mkl/0004-hardened.patch b/pkgs/development/compilers/julia-mkl/0004-hardened.patch
deleted file mode 100644
index 901f967c9d55..000000000000
--- a/pkgs/development/compilers/julia-mkl/0004-hardened.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From eddb251a00ace6e63e32e7dcb9e1ec632cac14e0 Mon Sep 17 00:00:00 2001
-From: Will Dietz <w@wdtz.org>
-Date: Wed, 1 Feb 2017 06:09:49 -0600
-Subject: [PATCH] Set pax flags on julia binaries to disable memory protection.
-
----
- Makefile | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/Makefile b/Makefile
-index 0e28cc87b..aab8cfa8d 100644
---- a/Makefile
-+++ b/Makefile
-@@ -91,6 +91,8 @@ julia-src-release julia-src-debug : julia-src-% : julia-deps julia_flisp.boot.in
- 
- julia-ui-release julia-ui-debug : julia-ui-% : julia-src-%
- 	@$(MAKE) $(QUIET_MAKE) -C $(BUILDROOT)/ui julia-$*
-+	@echo "setting PaX flags on $(JULIA_EXECUTABLE_$*)"
-+	@paxctl -czexm $(JULIA_EXECUTABLE_$*)
- 
- julia-inference : julia-base julia-ui-$(JULIA_BUILD_MODE) $(build_prefix)/.examples
- 	@$(MAKE) $(QUIET_MAKE) -C $(BUILDROOT) $(build_private_libdir)/inference.ji JULIA_BUILD_MODE=$(JULIA_BUILD_MODE)
--- 
-2.11.0
-
diff --git a/pkgs/development/compilers/julia-mkl/1.0.nix b/pkgs/development/compilers/julia-mkl/1.0.nix
deleted file mode 100644
index 528a0d26d056..000000000000
--- a/pkgs/development/compilers/julia-mkl/1.0.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./shared.nix {
-  majorVersion = "1";
-  minorVersion = "0";
-  maintenanceVersion = "1";
-  src_sha256 = "0bqb5c63c7jnb753nplqj5v4k9pvh792k8y4b1n5pq8jiibr86i0";
-}
diff --git a/pkgs/development/compilers/julia-mkl/default.nix b/pkgs/development/compilers/julia-mkl/default.nix
deleted file mode 100644
index 528a0d26d056..000000000000
--- a/pkgs/development/compilers/julia-mkl/default.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./shared.nix {
-  majorVersion = "1";
-  minorVersion = "0";
-  maintenanceVersion = "1";
-  src_sha256 = "0bqb5c63c7jnb753nplqj5v4k9pvh792k8y4b1n5pq8jiibr86i0";
-}
diff --git a/pkgs/development/compilers/julia-mkl/shared.nix b/pkgs/development/compilers/julia-mkl/shared.nix
deleted file mode 100644
index eca13e0f0eed..000000000000
--- a/pkgs/development/compilers/julia-mkl/shared.nix
+++ /dev/null
@@ -1,244 +0,0 @@
-{ majorVersion
-, minorVersion
-, maintenanceVersion
-, src_sha256
-}:
-{ stdenv, fetchurl, fetchzip, pkgs
-# build tools
-, gfortran, m4, makeWrapper, patchelf, perl, which, python2, paxctl
-, llvm, cmake
-# libjulia dependencies
-, libunwind, readline, utf8proc, zlib
-# standard library dependencies
-, curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
-# linear algebra
-#### # block for OpenBLAS
-/* , openblas */
-#### # block for MKL
-, mkl, llvmPackages
-####
-, arpack
-# Darwin frameworks
-, CoreServices, ApplicationServices
-}:
-
-with stdenv.lib;
-
-#### # block for openblas
-# All dependencies must use the same OpenBLAS.
-/* let
-  arpack_ = arpack;
-in
-let
-  arpack = arpack_.override { inherit openblas; };
-in */
-#### # block for MKL
-####
-
-let
-  dsfmtVersion = "2.2.3";
-  dsfmt = fetchurl {
-    url = "http://www.math.sci.hiroshima-u.ac.jp/~m-mat/MT/SFMT/dSFMT-src-${dsfmtVersion}.tar.gz";
-    sha256 = "03kaqbjbi6viz0n33dk5jlf6ayxqlsq4804n7kwkndiga9s4hd42";
-  };
-
-  libuvVersion = "ed3700c849289ed01fe04273a7bf865340b2bd7e";
-  libuv = fetchurl {
-    url = "https://api.github.com/repos/JuliaLang/libuv/tarball/${libuvVersion}";
-    sha256 = "137w666zsjw1p0ma3lf94d75hr1q45sgkfmbizkyji2qm57cnxjs";
-  };
-
-  rmathVersion = "0.1";
-  rmath-julia = fetchurl {
-    url = "https://api.github.com/repos/JuliaLang/Rmath-julia/tarball/v${rmathVersion}";
-    sha256 = "1qyps217175qhid46l8f5i1v8i82slgp23ia63x2hzxwfmx8617p";
-  };
-
-  virtualenvVersion = "15.0.0";
-  virtualenv = fetchurl {
-    url = "mirror://pypi/v/virtualenv/virtualenv-${virtualenvVersion}.tar.gz";
-    sha256 = "06fw4liazpx5vf3am45q2pdiwrv0id7ckv7n6zmpml29x6vkzmkh";
-  };
-
-  libwhichVersion = "81e9723c0273d78493dc8c8ed570f68d9ce7e89e";
-  libwhich = fetchurl {
-    url = "https://api.github.com/repos/vtjnash/libwhich/tarball/${libwhichVersion}";
-    sha256 = "1p7zg31kpmpbmh1znrk1xrbd074agx13b9q4dcw8n2zrwwdlbz3b";
-  };
-
-  llvmVersion = "6.0.0";
-  llvm = fetchurl {
-    url = "http://releases.llvm.org/6.0.0/llvm-${llvmVersion}.src.tar.xz";
-    sha256 = "0224xvfg6h40y5lrbnb9qaq3grmdc5rg00xq03s1wxjfbf8krx8z";
-  };
-
-  suitesparseVersion = "4.4.5";
-  suitesparse = fetchurl {
-    url = "http://faculty.cse.tamu.edu/davis/SuiteSparse/SuiteSparse-${suitesparseVersion}.tar.gz";
-    sha256 = "1jcbxb8jx5wlcixzf6n5dca2rcfx6mlcms1k2rl5gp67ay3bix43";
-  };
-  version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
-in
-
-stdenv.mkDerivation rec {
-  pname = "julia";
-  inherit version;
-  name = "${pname}-${version}";
-
-  src = fetchzip {
-    url = "https://github.com/JuliaLang/${pname}/releases/download/v${version}/${name}.tar.gz";
-    sha256 = src_sha256;
-  };
-
-  prePatch = ''
-    export PATH=$PATH:${cmake}/bin
-    mkdir deps/srccache
-    cp "${dsfmt}" "./deps/srccache/dsfmt-${dsfmtVersion}.tar.gz"
-    cp "${rmath-julia}" "./deps/srccache/Rmath-julia-${rmathVersion}.tar.gz"
-    cp "${libuv}" "./deps/srccache/libuv-${libuvVersion}.tar.gz"
-    cp "${virtualenv}" "./deps/srccache/virtualenv-${virtualenvVersion}.tar.gz"
-    cp "${libwhich}" "./deps/srccache/libwhich-${libwhichVersion}.tar.gz"
-    cp "${llvm}" "./deps/srccache/llvm-${llvmVersion}.src.tar.xz"
-    cp "${suitesparse}" "./deps/srccache/SuiteSparse-${suitesparseVersion}.tar.gz"
-  '';
-
-  patches = [
-    ./0001.1-use-system-utf8proc.patch
-  ] ++ stdenv.lib.optional stdenv.needsPax ./0004-hardened.patch;
-
-  postPatch = ''
-    patchShebangs . contrib
-    for i in backtrace cmdlineargs; do
-      mv test/$i.jl{,.off}
-      touch test/$i.jl
-    done
-    rm stdlib/Sockets/test/runtests.jl && touch stdlib/Sockets/test/runtests.jl
-    rm stdlib/Distributed/test/runtests.jl && touch stdlib/Distributed/test/runtests.jl
-    sed -e 's/Invalid Content-Type:/invalid Content-Type:/g' -i ./stdlib/LibGit2/test/libgit2.jl
-    sed -e 's/Failed to resolve /failed to resolve /g' -i ./stdlib/LibGit2/test/libgit2.jl
-  '';
-
-  buildInputs = [
-    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
-    pcre2.dev
-    #### # block for openblas
-    /* openblas */
-    #### # block for MKL
-    mkl llvmPackages.openmp
-    ####
-    openlibm openspecfun readline utf8proc
-    zlib
-  ]
-  ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
-  ;
-
-  nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which ]
-    ++ stdenv.lib.optional stdenv.needsPax paxctl;
-
-  makeFlags =
-    let
-      arch = head (splitString "-" stdenv.system);
-      march = { "x86_64" = "x86-64"; "i686" = "pentium4"; }."${arch}"
-              or (throw "unsupported architecture: ${arch}");
-      # Julia requires Pentium 4 (SSE2) or better
-      cpuTarget = { "x86_64" = "x86-64"; "i686" = "pentium4"; }."${arch}"
-                  or (throw "unsupported architecture: ${arch}");
-    in [
-      "ARCH=${arch}"
-      "MARCH=${march}"
-      "JULIA_CPU_TARGET=${cpuTarget}"
-      "PREFIX=$(out)"
-      "prefix=$(out)"
-      "SHELL=${stdenv.shell}"
-
-      "USE_SYSTEM_ARPACK=1"
-      #### # block for openblas
-      /* "USE_SYSTEM_BLAS=1"
-      "USE_BLAS64=${if openblas.blas64 then "1" else "0"}"
-      "LIBBLAS=-lopenblas"
-      "LIBBLASNAME=libopenblas"
-      "USE_SYSTEM_LAPACK=1"
-      "LIBLAPACK=-lopenblas"
-      "LIBLAPACKNAME=libopenblas" */
-      #### # block for MKL
-      "USE_INTEL_MKL=1"
-      ####
-
-
-      "USE_SYSTEM_FFTW=1"
-      "USE_SYSTEM_GMP=1"
-      "USE_SYSTEM_LIBGIT2=1"
-      "USE_SYSTEM_LIBUNWIND=1"
-
-      #"USE_SYSTEM_LLVM=1"
-      "LLVM_VER=6.0.0"
-
-      "USE_SYSTEM_MPFR=1"
-      "USE_SYSTEM_OPENLIBM=1"
-      "USE_SYSTEM_OPENSPECFUN=1"
-      "USE_SYSTEM_PATCHELF=1"
-      "USE_SYSTEM_PCRE=1"
-      "PCRE_CONFIG=${pcre2.dev}/bin/pcre2-config"
-      "PCRE_INCL_PATH=${pcre2.dev}/include/pcre2.h"
-      "USE_SYSTEM_READLINE=1"
-      "USE_SYSTEM_UTF8PROC=1"
-      "USE_SYSTEM_ZLIB=1"
-    ];
-
-  NIX_CFLAGS_COMPILE = [ "-fPIC" ];
-
-  LD_LIBRARY_PATH = makeLibraryPath [
-    arpack fftw fftwSinglePrec gmp libgit2 mpfr
-    #### # block for openblas
-    /* openblas */
-    #### # block for MKL
-    mkl llvmPackages.openmp
-    ####
-    openlibm
-    openspecfun pcre2
-  ];
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  enableParallelBuilding = true;
-
-  doCheck = !stdenv.isDarwin;
-  checkTarget = "testall";
-  # Julia's tests require read/write access to $HOME
-  preCheck = ''
-    export HOME="$NIX_BUILD_TOP"
-  '';
-
-  preBuild = ''
-    sed -e '/^install:/s@[^ ]*/doc/[^ ]*@@' -i Makefile
-    sed -e '/[$](DESTDIR)[$](docdir)/d' -i Makefile
-    export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
-  '';
-
-  postInstall = ''
-    # Symlink shared libraries from LD_LIBRARY_PATH into lib/julia,
-    # as using a wrapper with LD_LIBRARY_PATH causes segmentation
-    # faults when program returns an error:
-    #   $ julia -e 'throw(Error())'
-    find $(echo $LD_LIBRARY_PATH | sed 's|:| |g') -maxdepth 1 -name '*.${if stdenv.isDarwin then "dylib" else "so"}*' | while read lib; do
-      if [[ ! -e $out/lib/julia/$(basename $lib) ]]; then
-        ln -sv $lib $out/lib/julia/$(basename $lib)
-      fi
-    done
-  '';
-
-  passthru = {
-    inherit majorVersion minorVersion maintenanceVersion;
-    site = "share/julia/site/v${majorVersion}.${minorVersion}";
-  };
-
-  meta = {
-    description = "High-level performance-oriented dynamical language for technical computing";
-    homepage = https://julialang.org/;
-    license = stdenv.lib.licenses.mit;
-    maintainers = with stdenv.lib.maintainers; [ raskin rob garrison ];
-    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
-    broken = stdenv.isi686;
-  };
-}
diff --git a/pkgs/development/compilers/julia-packages/chrootenv.nix b/pkgs/development/compilers/julia-packages/chrootenv.nix
deleted file mode 100644
index 1a6b56368ff6..000000000000
--- a/pkgs/development/compilers/julia-packages/chrootenv.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ stdenv, lib, writeScript, buildFHSUserEnv, julia-manifest }:
-
-with builtins;
-let commonTargetPkgs = pkgs: with pkgs; [
-    /* gnumake
-    gcc
-    clang
-    python
-    gfortran
-    perl
-    m4
-    gawk
-    git
-    patch
-    cmake
-    pkgconfig
-    mkl */
-    wget
-    julia
-  ];
-
-  /* setupHook = writeText "setup-hook.sh" ''
-    addOpenmp() {
-        addToSearchPath LD_LIBRARY_PATH ${openmp}/lib
-    }
-    addEnvHooks "$targetOffset" addOpenmp
-  ''; */
-in
-buildFHSUserEnv {
-  name = "julia-chroot";
-  targetPkgs = commonTargetPkgs;
-  extraBuildCommands = ''
-    FILE="${julia-manifest}"
-    DIR="$(dirname "$FILE")"
-    mkdir -p $DIR
-    if [ ! -f $FILE ]; then
-      echo "Creating empty $FILE"
-      touch $FILE
-    fi
-  '';
-
-  passthru.run = buildFHSUserEnv {
-    name = "julia-run";
-
-    targetPkgs = commonTargetPkgs;
-
-    runScript = writeScript "julia-run" ''
-      #!${stdenv.shell}
-      shift
-      exec -- julia "$@"
-    '';
-  };
-
-  passthru.rebuild = buildFHSUserEnv {
-    name = "julia-rebuild";
-
-    targetPkgs = commonTargetPkgs;
-
-    runScript = writeScript "julia-rebuild" ''
-      #!${stdenv.shell}
-      cp ${julia-manifest} ${getEnv "HOME"}/.julia/environments/v1.0/Manifest.toml
-      julia -e "using Pkg; Pkg.instantiate()"
-    '';
-  };
-}
diff --git a/pkgs/development/compilers/julia-packages/default.nix b/pkgs/development/compilers/julia-packages/default.nix
deleted file mode 100644
index 8aa634f8ca1f..000000000000
--- a/pkgs/development/compilers/julia-packages/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ pkgs, newScope, writeScript, stdenv}:
-
-with builtins;
-let
-  callPackage = newScope self;
-
-  self = rec {
-    julia-manifest = "${getEnv "HOME"}" + "/.config/julia-nix/Manifest.toml";
-    /* julia-binary = callPackage ./julia.nix { }; */
-    julia-chroot = callPackage ./chrootenv.nix { };
-    julia-run = julia-chroot.run;
-    julia-freeze = writeScript "julia-freeze" ''
-    #!${stdenv.shell}
-    cp ${getEnv "HOME"}/.julia/environments/v1.0/Manifest.toml ${julia-manifest}
-    '';
-    julia-rebuild = julia-chroot.rebuild;
-  };
-
-in self
-
-/*
-TODO
-test rebuild / freeze with current nux Julia
-create julia-mkl package
- */
diff --git a/pkgs/development/compilers/julia-packages/julia.nix b/pkgs/development/compilers/julia-packages/julia.nix
deleted file mode 100644
index 6a7e515086ca..000000000000
--- a/pkgs/development/compilers/julia-packages/julia.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  name = "julia-binary-${version}";
-  version = "1.0.2";
-
-  src = fetchurl {
-    url = "https://julialang-s3.julialang.org/bin/linux/x64/1.0/julia-1.0.2-linux-x86_64.tar.gz";
-    sha256 = "0hpisary2n00vya6fxlfbzpkz2s82gi7lzgjsm3ari1wfm4kksg0";
-  };
-
-  /* dontBuild = true; */
-  installPhase = ''
-    cp -r . $out
-  '';
-  phases = ["unpackPhase" "installPhase"];
-
-  meta = with stdenv.lib; {
-    description = "The Julia Programming Language - binary distribution";
-    homepage = https://julialang.org/;
-    license = licenses.mit;
-    maintainers = with maintainers; [ tbenst ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bdb440a1ba7..75848c355678 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7234,18 +7234,6 @@ in
   julia_1 = julia_10;
   julia = julia_1;
 
-  julia-mkl_10 = callPackage ../development/compilers/julia-mkl/1.0.nix {
-    gmp = gmp6;
-    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
-  };
-
-  julia-mkl = julia-mkl_10;
-
-  julia-packages = callPackage ../development/compilers/julia-packages { };
-  julia-binary = julia-packages.julia-binary;
-  julia-chroot = julia-packages.julia-chroot;
-  julia-run = julia-chroot.run;
-
   jwasm =  callPackage ../development/compilers/jwasm { };
 
   kotlin = callPackage ../development/compilers/kotlin { };
@@ -16396,6 +16384,8 @@ in
 
   cmatrix = callPackage ../applications/misc/cmatrix { };
 
+  cmtk = callPackage ../applications/science/biology/cmtk { };
+
   cmus = callPackage ../applications/audio/cmus {
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
     libjack = libjack2;
