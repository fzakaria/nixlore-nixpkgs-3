From: "Valentin Lorentz" <progval+git@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mrustc: init at 0.9
Date: Sun, 19 Apr 2020 10:13:40 +0000
Message-ID: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542/commits/c214df698ba92e3b7ac598f3bfb0257d808c82b8
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 .../compilers/mrustc/bootstrap.nix            | 133 ++++++++++++++++++
 pkgs/development/compilers/mrustc/default.nix |  49 +++++++
 .../compilers/mrustc/minicargo.nix            |  50 +++++++
 .../0001-use-shared-mrustc-minicargo.patch    |  21 +++
 .../mrustc/patches/0002-use-shared-llvm.patch |  35 +++++
 .../mrustc/patches/0003-dont-build-llvm.patch |  14 ++
 .../mrustc/patches/0004-echo-newlines.patch   |  13 ++
 .../patches/0005-remove-time-dependency.patch |  25 ++++
 .../patches/0006-settable-rust-target.patch   |  11 ++
 .../patches/0007-increase-parallelism.patch   |  28 ++++
 pkgs/top-level/all-packages.nix               |   4 +
 12 files changed, 389 insertions(+)
 create mode 100644 pkgs/development/compilers/mrustc/bootstrap.nix
 create mode 100644 pkgs/development/compilers/mrustc/default.nix
 create mode 100644 pkgs/development/compilers/mrustc/minicargo.nix
 create mode 100644 pkgs/development/compilers/mrustc/patches/0001-use-shared-mrustc-minicargo.patch
 create mode 100644 pkgs/development/compilers/mrustc/patches/0002-use-shared-llvm.patch
 create mode 100644 pkgs/development/compilers/mrustc/patches/0003-dont-build-llvm.patch
 create mode 100644 pkgs/development/compilers/mrustc/patches/0004-echo-newlines.patch
 create mode 100644 pkgs/development/compilers/mrustc/patches/0005-remove-time-dependency.patch
 create mode 100644 pkgs/development/compilers/mrustc/patches/0006-settable-rust-target.patch
 create mode 100644 pkgs/development/compilers/mrustc/patches/0007-increase-parallelism.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1307b293fe98..0cc0c566475e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6104,6 +6104,12 @@
     githubId = 18549627;
     name = "Proglodyte";
   };
+  progval = {
+    email = "progval+nix@progval.net";
+    github = "ProgVal";
+    githubId = 406946;
+    name = "Valentin Lorentz";
+  };
   protoben = {
     email = "protob3n@gmail.com";
     github = "protoben";
diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
new file mode 100644
index 000000000000..e3d746a774f7
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -0,0 +1,133 @@
+{ stdenv
+, fetchurl
+, fetchFromGitHub
+, makeWrapper
+, mrustc
+, mrustc-minicargo
+, llvm_7
+, libffi
+, cmake
+, python3
+, zlib
+, libxml2
+, openssl
+, pkgconfig
+, curl
+, which
+, bash
+}:
+
+let
+  mrustcVersion = "0.9";
+  mrustcTag = "v${mrustcVersion}";
+  rustcVersion = "1.29.0";
+in
+
+stdenv.mkDerivation {
+  pname = "mrustc-bootstrap";
+  version = "${mrustcVersion}_${rustcVersion}";
+
+  src = fetchFromGitHub {
+    owner = "thepowersgang";
+    repo = "mrustc";
+    rev = mrustcTag;
+    sha256 = "194ny7vsks5ygiw7d8yxjmp1qwigd71ilchis6xjl6bb2sj97rd2";
+  };
+  rustcSrc = fetchurl {
+    url = "https://static.rust-lang.org/dist/rustc-${rustcVersion}-src.tar.gz";
+    sha256 = "1sb15znckj8pc8q3g7cq03pijnida6cg64yqmgiayxkzskzk9sx4";
+  };
+
+  postUnpack = "tar -xf $rustcSrc -C source/";
+
+  # the rust build system complains that nix alters the checksums
+  dontFixLibtool = true;
+
+  patches = [
+    ./patches/0001-use-shared-mrustc-minicargo.patch
+    ./patches/0002-use-shared-llvm.patch
+    ./patches/0003-dont-build-llvm.patch
+    ./patches/0004-echo-newlines.patch
+    ./patches/0005-remove-time-dependency.patch
+    ./patches/0006-settable-rust-target.patch
+    ./patches/0007-increase-parallelism.patch
+  ];
+
+  postPatch = ''
+    echo "applying patch ./rustc-${rustcVersion}-src.patch"
+    patch -p0 -d rustc-${rustcVersion}-src/ < rustc-${rustcVersion}-src.patch
+  '';
+
+  # rustc unfortunately needs cmake to compile llvm-rt but doesn't
+  # use it for the normal build. This disables cmake in Nix.
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    stdenv which bash makeWrapper
+    # compiling toolchain
+    mrustc mrustc-minicargo
+    # for rustc
+    llvm_7 libffi cmake python3 zlib libxml2
+    # for cargo
+    openssl pkgconfig curl cmake
+  ];
+
+  # Use shared mrustc/minicargo/llvm instead of rebuilding them
+  MRUSTC = "${mrustc}/bin/mrustc";
+  MINICARGO = "${mrustc-minicargo}/bin/minicargo";
+  LLVM_CONFIG = "${llvm_7}/bin/llvm-config";
+
+  RUSTC_TARGET = stdenv.buildPlatform.config;
+
+  buildPhase = ''
+    echo minicargo.mk: libs
+    make -f minicargo.mk PARLEVEL=$NIX_BUILD_CORES LIBS
+
+    echo minicargo.mk: deps
+    mkdir -p output/cargo-build
+    # minicargo has concurrency issues when running these; let's build them
+    # without parallelism
+    for crate in regex regex-0.2.11 curl-sys
+    do
+      echo "building $crate"
+      minicargo rustc-${rustcVersion}-src/src/vendor/$crate --vendor-dir rustc-${rustcVersion}-src/src/vendor --output-dir output/cargo-build -L output/
+    done
+
+    echo minicargo.mk: rustc
+    make -f minicargo.mk PARLEVEL=$NIX_BUILD_CORES output/rustc
+
+    echo minicargo.mk: cargo
+    make -f minicargo.mk PARLEVEL=$NIX_BUILD_CORES output/cargo
+
+    echo run_rustc
+    make -C run_rustc PARLEVEL=$NIX_BUILD_CORES
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    run_rustc/output/prefix/bin/hello_world | grep "hello, world"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/ $out/lib/
+    cp run_rustc/output/prefix/bin/cargo $out/bin/cargo
+    cp run_rustc/output/prefix/bin/rustc_binary $out/bin/rustc
+
+    cp -r run_rustc/output/prefix/lib/* $out/lib/
+    cp $out/lib/rustlib/${stdenv.buildPlatform.config}/lib/*.so $out/lib/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/thepowersgang/mrustc";
+    description = "A minimal build of Rust";
+    longDescription = ''
+      A minimal build of Rust, built from source using mrustc.
+      This is useful for bootstrapping the main Rust compiler without
+      an initial binary toolchain download.
+    '';
+    maintainers = with maintainers; [ progval ];
+    license = with licenses; [ mit asl20 ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/development/compilers/mrustc/default.nix b/pkgs/development/compilers/mrustc/default.nix
new file mode 100644
index 000000000000..09bd0ea1ad35
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/default.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, fetchFromGitHub
+, zlib
+}:
+
+let
+  version = "0.9";
+  tag = "v${version}";
+  rev = "15773561e40ca5c8cffe0a618c544b6cfdc5ad7e";
+in
+
+stdenv.mkDerivation {
+  inherit version;
+  pname = "mrustc";
+
+  src = fetchFromGitHub {
+    owner = "thepowersgang";
+    repo = "mrustc";
+    rev = tag;
+    sha256 = "194ny7vsks5ygiw7d8yxjmp1qwigd71ilchis6xjl6bb2sj97rd2";
+  };
+
+  postPatch = ''
+    sed -i 's/\$(shell git show --pretty=%H -s)/${rev}/' Makefile
+    sed -i 's/\$(shell git symbolic-ref -q --short HEAD || git describe --tags --exact-match)/${tag}/' Makefile
+    sed -i 's/\$(shell git diff-index --quiet HEAD; echo $$?)/0/' Makefile
+  '';
+
+  buildInputs = [ stdenv zlib ];
+  buildPhase = "make -j $NIX_BUILD_CORES";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/mrustc $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Mutabah's Rust Compiler";
+    longDescription = ''
+      In-progress alternative rust compiler, written in C++.
+      Capable of building a fully-working copy of rustc,
+      but not yet suitable for everyday use.
+    '';
+    homepage = "https://github.com/thepowersgang/mrustc";
+    license = licenses.mit;
+    maintainers = [ maintainers.progval ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/compilers/mrustc/minicargo.nix b/pkgs/development/compilers/mrustc/minicargo.nix
new file mode 100644
index 000000000000..f60a449c8a89
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/minicargo.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, fetchFromGitHub
+, makeWrapper
+, mrustc
+}:
+
+let
+  version = "0.9";
+  tag = "v${version}";
+in
+
+stdenv.mkDerivation {
+  inherit version;
+  pname = "mrustc-minicargo";
+
+  src = fetchFromGitHub {
+    owner = "thepowersgang";
+    repo = "mrustc";
+    rev = tag;
+    sha256 = "194ny7vsks5ygiw7d8yxjmp1qwigd71ilchis6xjl6bb2sj97rd2";
+  };
+
+  buildInputs = [ stdenv makeWrapper ];
+
+  # Not actually required at build time, only at run time
+  propagatedBuildInputs = [ mrustc ];
+
+  buildPhase = "make -f minicargo.mk -j $NIX_BUILD_CORES tools/bin/minicargo";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp tools/bin/minicargo $out/bin
+
+    # without it, minicargo defaults to "<minicargo_path>/../../bin/mrustc" 
+    wrapProgram "$out/bin/minicargo" --set MRUSTC_PATH ${mrustc}/bin/mrustc
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A minimalist builder for Rust";
+    longDescription = ''
+      A minimalist builder for Rust, similar to Cargo but written in C++.
+      Designed to work with mrustc to build Rust projects
+      (like the Rust compiler itself).
+    '';
+    homepage = "https://github.com/thepowersgang/mrustc";
+    license = licenses.mit;
+    maintainers = [ maintainers.progval ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/compilers/mrustc/patches/0001-use-shared-mrustc-minicargo.patch b/pkgs/development/compilers/mrustc/patches/0001-use-shared-mrustc-minicargo.patch
new file mode 100644
index 000000000000..523acf218a7e
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0001-use-shared-mrustc-minicargo.patch
@@ -0,0 +1,21 @@
+--- a/minicargo.mk
++++ b/minicargo.mk
+@@ -25,8 +25,8 @@
+ 
+ OUTDIR := output$(OUTDIR_SUF)/
+ 
+-MRUSTC := bin/mrustc
+-MINICARGO := tools/bin/minicargo
++MRUSTC ?= bin/mrustc
++MINICARGO ?= tools/bin/minicargo
+ RUSTC_OUT_BIN := rustc
+ ifeq ($(RUSTC_VERSION),1.29.0)
+   RUSTC_OUT_BIN := rustc_binary
+@@ -42,7 +42,6 @@
+ LLVM_TARGETS ?= X86;ARM;AArch64#;Mips;PowerPC;SystemZ;JSBackend;MSP430;Sparc;NVPTX
+ OVERRIDE_DIR := script-overrides/$(RUSTC_CHANNEL)-$(RUSTC_VERSION)$(OVERRIDE_SUFFIX)/
+ 
+-.PHONY: bin/mrustc tools/bin/minicargo
+ .PHONY: $(OUTDIR)libstd.rlib $(OUTDIR)libtest.rlib $(OUTDIR)libpanic_unwind.rlib $(OUTDIR)libproc_macro.rlib
+ .PHONY: $(OUTDIR)rustc $(OUTDIR)cargo
+ 
diff --git a/pkgs/development/compilers/mrustc/patches/0002-use-shared-llvm.patch b/pkgs/development/compilers/mrustc/patches/0002-use-shared-llvm.patch
new file mode 100644
index 000000000000..24a3a795cb8f
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0002-use-shared-llvm.patch
@@ -0,0 +1,35 @@
+--- a/minicargo.mk
++++ b/minicargo.mk
+@@ -37,7 +37,7 @@
+ 	RUSTCSRC := rustc-$(RUSTC_VERSION)-src/
+ endif
+ 
+-LLVM_CONFIG := $(RUSTCSRC)build/bin/llvm-config
++LLVM_CONFIG ?= $(RUSTCSRC)build/bin/llvm-config
+ RUSTC_TARGET ?= x86_64-unknown-linux-gnu
+ LLVM_TARGETS ?= X86;ARM;AArch64#;Mips;PowerPC;SystemZ;JSBackend;MSP430;Sparc;NVPTX
+ OVERRIDE_DIR := script-overrides/$(RUSTC_CHANNEL)-$(RUSTC_VERSION)$(OVERRIDE_SUFFIX)/
+
+--- a/run_rustc/Makefile
++++ b/run_rustc/Makefile
+@@ -20,7 +20,7 @@
+ LIBDIR_S := $(PREFIX_S)lib/rustlib/$(RUSTC_TARGET)/lib/
+ BINDIR_S := $(PREFIX_S)bin/
+ 
+-LLVM_CONFIG := $(RUST_SRC)../build/bin/llvm-config
++LLVM_CONFIG ?= $(RUST_SRC)../build/bin/llvm-config
+ LLVM_TARGETS ?= X86;ARM;AArch64#;Mips;PowerPC;SystemZ;JSBackend;MSP430;Sparc;NVPTX
+ 
+ RUSTC_ENV_VARS := CFG_COMPILER_HOST_TRIPLE=$(RUSTC_TARGET)
+--- a/rustc-1.29.0-src/src/librustc_llvm/lib.rs
+--- b/rustc-1.29.0-src/src/librustc_llvm/lib.rs
+@@ -23,6 +23,9 @@
+ #![feature(link_args)]
+ #![feature(static_nobundle)]
+ 
++// https://github.com/rust-lang/rust/issues/34486
++#[link(name = "ffi")] extern {}
++
+ // See librustc_cratesio_shim/Cargo.toml for a comment explaining this.
+ #[allow(unused_extern_crates)]
+ extern crate rustc_cratesio_shim;
diff --git a/pkgs/development/compilers/mrustc/patches/0003-dont-build-llvm.patch b/pkgs/development/compilers/mrustc/patches/0003-dont-build-llvm.patch
new file mode 100644
index 000000000000..7ae8d191d87c
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0003-dont-build-llvm.patch
@@ -0,0 +1,14 @@
+--- a/minicargo.mk
++++ b/minicargo.mk
+@@ -116,11 +116,6 @@
+ LLVM_CMAKE_OPTS += CMAKE_BUILD_TYPE=RelWithDebInfo
+ 
+ 
+-$(LLVM_CONFIG): $(RUSTCSRC)build/Makefile
+-	$Vcd $(RUSTCSRC)build && $(MAKE)
+-$(RUSTCSRC)build/Makefile: $(RUSTCSRC)src/llvm/CMakeLists.txt
+-	@mkdir -p $(RUSTCSRC)build
+-	$Vcd $(RUSTCSRC)build && cmake $(addprefix -D , $(LLVM_CMAKE_OPTS)) ../src/llvm
+ 
+ 
+ #
diff --git a/pkgs/development/compilers/mrustc/patches/0004-echo-newlines.patch b/pkgs/development/compilers/mrustc/patches/0004-echo-newlines.patch
new file mode 100644
index 000000000000..f4a4acca8578
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0004-echo-newlines.patch
@@ -0,0 +1,13 @@
+--- a/run_rustc/Makefile
++++ b/run_rustc/Makefile
+@@ -103,7 +103,9 @@
+ else
+ 	cp $(OUTDIR)build-rustc/release/rustc_binary $(BINDIR)rustc_binary
+ endif
+-	echo '#!/bin/sh\nd=$$(dirname $$0)\nLD_LIBRARY_PATH="$(abspath $(LIBDIR))" $$d/rustc_binary $$@' >$@
++	echo '#!$(shell which bash)' > $@
++	echo 'd=$$(dirname $$0)' >> $@
++	echo 'LD_LIBRARY_PATH="$(abspath $(LIBDIR))" $$d/rustc_binary $$@' >> $@
+ 	chmod +x $@
+ 
+ $(BINDIR)hello_world: $(RUST_SRC)test/run-pass/hello.rs $(LIBDIR)libstd.rlib $(BINDIR)rustc
diff --git a/pkgs/development/compilers/mrustc/patches/0005-remove-time-dependency.patch b/pkgs/development/compilers/mrustc/patches/0005-remove-time-dependency.patch
new file mode 100644
index 000000000000..07096a384878
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0005-remove-time-dependency.patch
@@ -0,0 +1,25 @@
+--- a/run_rustc/Makefile
++++ b/run_rustc/Makefile
+@@ -111,7 +111,7 @@
+ $(BINDIR)hello_world: $(RUST_SRC)test/run-pass/hello.rs $(LIBDIR)libstd.rlib $(BINDIR)rustc
+ 	@mkdir -p $(dir $@)
+ 	@echo "[RUSTC] -o $@"
+-	$Vtime $(DBG) $(BINDIR)rustc $(RUSTFLAGS_$@) -L $(LIBDIR) -L ../output/libs $< -o $@
++	$V $(DBG) $(BINDIR)rustc $(RUSTFLAGS_$@) -L $(LIBDIR) -L ../output/libs $< -o $@
+ 
+ # 
+ # - Build libstd in a hacky hard-coded way first, to allow build scripts to work
+@@ -119,11 +119,11 @@
+ $(LIBDIR_S)lib%.rlib: $(RUST_SRC)lib%/lib.rs $(BINDIR_S)rustc
+ 	@mkdir -p $(dir $@)
+ 	@echo "[RUSTC] -o $@"
+-	$Vtime $(DBG) $(BINDIR_S)rustc --crate-type rlib --crate-name $* -L $(LIBDIR_S) $< -o $@ $(RUSTFLAGS_$*)
++	$V $(DBG) $(BINDIR_S)rustc --crate-type rlib --crate-name $* -L $(LIBDIR_S) $< -o $@ $(RUSTFLAGS_$*)
+ $(LIBDIR_S)lib%.rlib: $(RUST_SRC)lib%/src/lib.rs $(BINDIR_S)rustc
+ 	@mkdir -p $(dir $@)
+ 	@echo "[RUSTC] -o $@"
+-	$Vtime $(DBG) $(BINDIR_S)rustc --crate-type rlib --crate-name $* -L $(LIBDIR_S) $< -o $@ $(RUSTFLAGS_$*)
++	$V $(DBG) $(BINDIR_S)rustc --crate-type rlib --crate-name $* -L $(LIBDIR_S) $< -o $@ $(RUSTFLAGS_$*)
+ 
+ fcn_extcrate = $(patsubst %,$(LIBDIR_S)lib%.rlib,$(1))
+ 
diff --git a/pkgs/development/compilers/mrustc/patches/0006-settable-rust-target.patch b/pkgs/development/compilers/mrustc/patches/0006-settable-rust-target.patch
new file mode 100644
index 000000000000..c58a58524f9d
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0006-settable-rust-target.patch
@@ -0,0 +1,11 @@
+--- a/run_rustc/Makefile3
++++ b/run_rustc/Makefile
+@@ -9,7 +9,7 @@
+ OUTDIR_SUF ?= -$(RUSTC_VERSION)
+ endif
+ 
+-RUSTC_TARGET := x86_64-unknown-linux-gnu
++RUSTC_TARGET ?= x86_64-unknown-linux-gnu
+ 
+ OUTDIR := output$(OUTDIR_SUF)/
+ PREFIX := $(OUTDIR)prefix/
diff --git a/pkgs/development/compilers/mrustc/patches/0007-increase-parallelism.patch b/pkgs/development/compilers/mrustc/patches/0007-increase-parallelism.patch
new file mode 100644
index 000000000000..ce1fec572627
--- /dev/null
+++ b/pkgs/development/compilers/mrustc/patches/0007-increase-parallelism.patch
@@ -0,0 +1,28 @@
+--- a/run_rustc/Makefile
++++ b/run_rustc/Makefile
+@@ -79,14 +79,14 @@
+ 	@mkdir -p $(OUTDIR)build-std
+ 	@mkdir -p $(LIBDIR)
+ 	@echo [CARGO] $(RUST_SRC)libstd/Cargo.toml
+-	$VCARGO_TARGET_DIR=$(OUTDIR)build-std RUSTC=$(BINDIR_S)rustc $(CARGO_ENV) $(BINDIR)cargo build --manifest-path $(RUST_SRC)libstd/Cargo.toml  -j 1 --release --features panic-unwind
++	$VCARGO_TARGET_DIR=$(OUTDIR)build-std RUSTC=$(BINDIR_S)rustc $(CARGO_ENV) $(BINDIR)cargo build --manifest-path $(RUST_SRC)libstd/Cargo.toml  -j $(NIX_BUILD_CORES) --release --features panic-unwind
+ 	$Vcp --remove-destination $(OUTDIR)build-std/release/deps/*.rlib $(LIBDIR)
+ 	$Vcp --remove-destination $(OUTDIR)build-std/release/deps/*.so $(LIBDIR)
+ # libtest
+ $(LIBDIR)libtest.rlib: $(BINDIR)rustc_m $(LIBDIR)libstd.rlib $(CARGO_HOME)config
+ 	@mkdir -p $(OUTDIR)build-test
+ 	@echo [CARGO] $(RUST_SRC)libtest/Cargo.toml
+-	$VCARGO_TARGET_DIR=$(OUTDIR)build-test RUSTC=$(BINDIR)rustc_m $(CARGO_ENV) $(BINDIR)cargo build --manifest-path $(RUST_SRC)libtest/Cargo.toml  -j 1 --release
++	$VCARGO_TARGET_DIR=$(OUTDIR)build-test RUSTC=$(BINDIR)rustc_m $(CARGO_ENV) $(BINDIR)cargo build --manifest-path $(RUST_SRC)libtest/Cargo.toml  -j $(NIX_BUILD_CORES) --release
+ 	@mkdir -p $(LIBDIR)
+ 	$Vcp --remove-destination $(OUTDIR)build-test/release/deps/*.rlib $(LIBDIR)
+ 	$Vcp --remove-destination $(OUTDIR)build-test/release/deps/*.so $(LIBDIR)
+@@ -95,7 +95,7 @@
+ $(BINDIR)rustc: $(BINDIR)rustc_m $(BINDIR)cargo $(CARGO_HOME)config $(LIBDIR)libtest.rlib
+ 	@mkdir -p $(PREFIX)tmp
+ 	@echo [CARGO] $(RUST_SRC)rustc/Cargo.toml
+-	$V$(RUSTC_ENV_VARS) TMPDIR=$(abspath $(PREFIX)tmp) CARGO_TARGET_DIR=$(OUTDIR)build-rustc RUSTC=$(BINDIR)rustc_m RUSTC_ERROR_METADATA_DST=$(abspath $(PREFIX)) $(CARGO_ENV) $(BINDIR)cargo build --manifest-path $(RUST_SRC)rustc/Cargo.toml --release -j 1
++	$V$(RUSTC_ENV_VARS) TMPDIR=$(abspath $(PREFIX)tmp) CARGO_TARGET_DIR=$(OUTDIR)build-rustc RUSTC=$(BINDIR)rustc_m RUSTC_ERROR_METADATA_DST=$(abspath $(PREFIX)) $(CARGO_ENV) $(BINDIR)cargo build --manifest-path $(RUST_SRC)rustc/Cargo.toml --release -j $(NIX_BUILD_CORES)
+ 	cp $(OUTDIR)build-rustc/release/deps/*.so $(LIBDIR)
+ 	cp $(OUTDIR)build-rustc/release/deps/*.rlib $(LIBDIR)
+ ifeq ($(RUSTC_VERSION),1.19.0)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fc209f44bbb..9c1cbf133b7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8963,6 +8963,10 @@ in
     inherit (darwin) apple_sdk;
   };
 
+  mrustc = callPackage ../development/compilers/mrustc { };
+  mrustc-minicargo = callPackage ../development/compilers/mrustc/minicargo.nix { };
+  mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix { };
+
   rust_1_42 = callPackage ../development/compilers/rust/1_42.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
