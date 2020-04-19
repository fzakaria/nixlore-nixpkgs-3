From: "Valentin Lorentz" <progval+git@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: bootstrap from source using mrustc
Date: Sun, 19 Apr 2020 10:13:41 +0000
Message-ID: <85542.patch.c27a821584b0@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542/commits/c27a821584b042efa77f342de3dd7e4f1660ff1e
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix           |   3 +-
 .../compilers/rust/0002-serde.patch           |  26 +++
 .../compilers/rust/0003-proc-macro.patch      |  19 ++
 pkgs/development/compilers/rust/1_29.nix      |  31 ++++
 pkgs/development/compilers/rust/1_30.nix      |  33 ++++
 pkgs/development/compilers/rust/1_31.nix      |  34 ++++
 pkgs/development/compilers/rust/1_32.nix      |  34 ++++
 pkgs/development/compilers/rust/1_33.nix      |  34 ++++
 pkgs/development/compilers/rust/1_34.nix      |  34 ++++
 pkgs/development/compilers/rust/1_35.nix      |  34 ++++
 pkgs/development/compilers/rust/1_36.nix      |  34 ++++
 pkgs/development/compilers/rust/1_37.nix      |  43 +++++
 pkgs/development/compilers/rust/1_38.nix      |  34 ++++
 pkgs/development/compilers/rust/1_39.nix      |  34 ++++
 pkgs/development/compilers/rust/1_40.nix      |  33 ++++
 pkgs/development/compilers/rust/1_41.nix      |  40 +++++
 pkgs/development/compilers/rust/1_42.nix      |  23 ++-
 pkgs/development/compilers/rust/binary.nix    | 162 +++++++++---------
 pkgs/development/compilers/rust/cargo.nix     |   6 +-
 pkgs/development/compilers/rust/default.nix   |  19 +-
 pkgs/development/compilers/rust/rustc.nix     |  13 +-
 pkgs/top-level/all-packages.nix               |  48 ++++++
 22 files changed, 659 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/development/compilers/rust/0002-serde.patch
 create mode 100644 pkgs/development/compilers/rust/0003-proc-macro.patch
 create mode 100644 pkgs/development/compilers/rust/1_29.nix
 create mode 100644 pkgs/development/compilers/rust/1_30.nix
 create mode 100644 pkgs/development/compilers/rust/1_31.nix
 create mode 100644 pkgs/development/compilers/rust/1_32.nix
 create mode 100644 pkgs/development/compilers/rust/1_33.nix
 create mode 100644 pkgs/development/compilers/rust/1_34.nix
 create mode 100644 pkgs/development/compilers/rust/1_35.nix
 create mode 100644 pkgs/development/compilers/rust/1_36.nix
 create mode 100644 pkgs/development/compilers/rust/1_37.nix
 create mode 100644 pkgs/development/compilers/rust/1_38.nix
 create mode 100644 pkgs/development/compilers/rust/1_39.nix
 create mode 100644 pkgs/development/compilers/rust/1_40.nix
 create mode 100644 pkgs/development/compilers/rust/1_41.nix

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 93770d71a10d..0aef6be24b99 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -17,6 +17,7 @@
 , buildType ? "release"
 , meta ? {}
 , target ? null
+, rustTargetPrefix ? ""
 , cargoVendorDir ? null
 , ... } @ args:
 
@@ -56,7 +57,7 @@ let
   cxxForBuild="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
   ccForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
   cxxForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
-  releaseDir = "target/${rustTarget}/${buildType}";
+  releaseDir = "${rustTargetPrefix}target/${rustTarget}/${buildType}";
 
 in
 
diff --git a/pkgs/development/compilers/rust/0002-serde.patch b/pkgs/development/compilers/rust/0002-serde.patch
new file mode 100644
index 000000000000..008d667ac51a
--- /dev/null
+++ b/pkgs/development/compilers/rust/0002-serde.patch
@@ -0,0 +1,26 @@
+From 036c87c82793f1da9f98445e8e27462cc19bbe0a Mon Sep 17 00:00:00 2001
+From: John Ericson <John.Ericson@Obsidian.Systems>
+Date: Sat, 22 Feb 2020 14:38:38 -0500
+Subject: [PATCH] Allow getting `no_std` from the config file
+
+Currently, it is only set correctly in the sanity checking implicit
+default fallback code. Having a config file at all will for force
+`no_std = false`.
+---
+ src/bootstrap/config.rs | 3 +++
+ src/bootstrap/sanity.rs | 4 +---
+ 2 files changed, 4 insertions(+), 3 deletions(-)
+
+--- a/src/bootstrap/toolstate.rs
++++ b/src/bootstrap/toolstate.rs
+@@ -8,6 +8,9 @@
+ // option. This file may not be copied, modified, or distributed
+ // except according to those terms.
+ 
++
++use serde_json;
++
+ #[derive(Copy, Clone, Debug, Deserialize, Serialize, PartialEq, Eq)]
+ #[serde(rename_all = "kebab-case")]
+ /// Whether a tool can be compiled, tested or neither
+
diff --git a/pkgs/development/compilers/rust/0003-proc-macro.patch b/pkgs/development/compilers/rust/0003-proc-macro.patch
new file mode 100644
index 000000000000..5f3da53708a5
--- /dev/null
+++ b/pkgs/development/compilers/rust/0003-proc-macro.patch
@@ -0,0 +1,19 @@
+--- a/src/vendor/proc-macro2/Cargo.toml
++++ b/src/vendor/proc-macro2/Cargo.toml
+@@ -27,12 +27,14 @@
+ 
+ [lib]
+ doctest = false
++[dependencies]
++proc_macro = { path = "../../libproc_macro", optional = true }
+ [dependencies.unicode-xid]
+ version = "0.1"
+ 
+ [features]
+ default = ["proc-macro"]
+ nightly = ["proc-macro"]
+-proc-macro = []
++proc-macro = ["proc_macro"]
+ [badges.travis-ci]
+ repository = "alexcrichton/proc-macro2"
+
diff --git a/pkgs/development/compilers/rust/1_29.nix b/pkgs/development/compilers/rust/1_29.nix
new file mode 100644
index 000000000000..ba76e6555ce9
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_29.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_7
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.29.0";
+  rustcSha256 = "1sb15znckj8pc8q3g7cq03pijnida6cg64yqmgiayxkzskzk9sx4";
+
+  llvm = llvm_7;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.mrustc-full;
+    cargo = buildPackages.mrustc-full;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_29;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_7" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_30.nix b/pkgs/development/compilers/rust/1_30.nix
new file mode 100644
index 000000000000..02c80e4c4308
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_30.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_7
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.30.1";
+  rustcSha256 = "0aavdc1lqv0cjzbqwl5n59yd0bqdlhn0zas61ljf38yrvc18k8rn";
+
+  llvm = llvm_7;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.mrustc-bootstrap;
+    cargo = buildPackages.mrustc-bootstrap;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_30;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_7" ])
+
diff --git a/pkgs/development/compilers/rust/1_31.nix b/pkgs/development/compilers/rust/1_31.nix
new file mode 100644
index 000000000000..50e148ee2c3a
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_31.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_7
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.31.1";
+  rustcSha256 = "01pg2619bwjnhjbphryrbkwaz0lw8cfffm4xlz35znzipb04vmcs";
+
+  llvm = llvm_7;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_30.packages.stable.rustc;
+    cargo = buildPackages.rust_1_30.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_31;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_7" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_32.nix b/pkgs/development/compilers/rust/1_32.nix
new file mode 100644
index 000000000000..3970656f4175
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_32.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_7
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.32.0";
+  rustcSha256 = "0ji2l9xv53y27xy72qagggvq47gayr5lcv2jwvmfirx029vlqnac";
+
+  llvm = llvm_7;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_31.packages.stable.rustc;
+    cargo = buildPackages.rust_1_31.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_32;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_7" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_33.nix b/pkgs/development/compilers/rust/1_33.nix
new file mode 100644
index 000000000000..a6160f91f454
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_33.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_7
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.33.0";
+  rustcSha256 = "152x91mg7bz4ygligwjb05fgm1blwy2i70s2j03zc9jiwvbsh0as";
+
+  llvm = llvm_7;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_32.packages.stable.rustc;
+    cargo = buildPackages.rust_1_32.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_33;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_7" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_34.nix b/pkgs/development/compilers/rust/1_34.nix
new file mode 100644
index 000000000000..4163e2d19334
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_34.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.34.2";
+  rustcSha256 = "0mig0prkmlnpbba1cmi17vlsl88ikv5pi26zjy2kcr64l62lm6n6";
+
+  llvm = llvm_8;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_33.packages.stable.rustc;
+    cargo = buildPackages.rust_1_33.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_34;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_35.nix b/pkgs/development/compilers/rust/1_35.nix
new file mode 100644
index 000000000000..e56c38097ea6
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_35.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.35.0";
+  rustcSha256 = "0bbizy6b7002v1rdhrxrf5gijclbyizdhkglhp81ib3bf5x66kas";
+
+  llvm = llvm_8;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_34.packages.stable.rustc;
+    cargo = buildPackages.rust_1_34.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_35;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_36.nix b/pkgs/development/compilers/rust/1_36.nix
new file mode 100644
index 000000000000..beb6b7e12dc1
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_36.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.36.0";
+  rustcSha256 = "06xv2p6zq03lidr0yaf029ii8wnjjqa894nkmrm6s0rx47by9i04";
+
+  llvm = llvm_8;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_35.packages.stable.rustc;
+    cargo = buildPackages.rust_1_35.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_36;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_37.nix b/pkgs/development/compilers/rust/1_37.nix
new file mode 100644
index 000000000000..d7051553fee1
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_37.nix
@@ -0,0 +1,43 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.37.0";
+  rustcSha256 = "1hrqprybhkhs6d9b5pjskfnc5z9v2l2gync7nb39qjb5s0h703hj";
+
+  llvm = llvm_8;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_36.packages.stable.rustc;
+    cargo = buildPackages.rust_1_36.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_37;
+
+  # This specific version of Rust requires compiler-rt (for profiling).
+  # See also:
+  # * https://github.com/NixOS/nixpkgs/commit/b7a828031238b0962cd91131eba50844ef401b93
+  # * https://github.com/NixOS/nixpkgs/commit/adb15c3a63fd96edcf7585394b8ccbeb1ceee336
+  rustcPreConfigure = ''
+    mkdir src/llvm-project/compiler-rt
+    tar xf ${llvmPackages_5.compiler-rt.src} -C src/llvm-project/compiler-rt --strip-components=1
+  '';
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_38.nix b/pkgs/development/compilers/rust/1_38.nix
new file mode 100644
index 000000000000..c21b627fd0a5
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_38.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.38.0";
+  rustcSha256 = "101dlpsfkq67p0hbwx4acqq6n90dj4bbprndizpgh1kigk566hk4";
+
+  llvm = llvm_8;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_37.packages.stable.rustc;
+    cargo = buildPackages.rust_1_37.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_38;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_39.nix b/pkgs/development/compilers/rust/1_39.nix
new file mode 100644
index 000000000000..8556491664b0
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_39.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.39.0";
+  rustcSha256 = "0mwkc1bnil2cfyf6nglpvbn2y0zfbv44zfhsd5qg4c9rm6vgd8dl";
+
+  llvm = llvm_8;
+
+  # rustc-dev didn't exist yet
+  enableRustcDev = false;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_38.packages.stable.rustc;
+    cargo = buildPackages.rust_1_38.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_39;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_40.nix b/pkgs/development/compilers/rust/1_40.nix
new file mode 100644
index 000000000000..bec08a536feb
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_40.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.40.0";
+  rustcSha256 = "1ba9llwhqm49w7sz3z0gqscj039m53ky9wxzhaj11z6yg1ah15yx";
+
+  llvm = llvm_8;
+
+  enableRustcDev = true;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_39.packages.stable.rustc;
+    cargo = buildPackages.rust_1_39.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_40;
+
+  rustcPatches = [
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_41.nix b/pkgs/development/compilers/rust/1_41.nix
new file mode 100644
index 000000000000..ef40a403719b
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_41.nix
@@ -0,0 +1,40 @@
+{ stdenv, lib, fetchpatch
+, buildPackages
+, newScope, callPackage
+, CoreFoundation, Security
+, llvmPackages_5
+, llvm_8
+, pkgsBuildTarget, pkgsBuildBuild
+} @ args:
+
+import ./default.nix {
+  rustcVersion = "1.41.1";
+  rustcSha256 = "0jypz2mrzac41sj0zh07yd1z36g2s2rvgsb8g624sk4l14n84ijm";  # FIXME
+
+  llvm = llvm_8;
+
+  enableRustcDev = true;
+
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_40.packages.stable.rustc;
+    cargo = buildPackages.rust_1_40.packages.stable.cargo;
+  };
+
+  selectRustPackage = pkgs: pkgs.rust_1_41;
+
+  rustcPatches = [
+    # Allow getting no_std from the config file. See:
+    # * https://github.com/NixOS/nixpkgs/commit/0b0e6918331b1e99d2b148e296a9bd0cd0dd5479
+    # * https://github.com/rust-lang/rust/pull/69381
+    (fetchpatch {
+      url = "https://github.com/QuiltOS/rust/commit/f1803452b9e95bfdbc3b8763138b9f92c7d12b46.diff";
+      sha256 = "1mzxaj46bq7ll617wg0mqnbnwr1da3hd4pbap8bjwhs3kfqnr7kk";
+    })
+  ];
+}
+
+(builtins.removeAttrs args [ "fetchpatch" "llvm_8" ])
+
+
diff --git a/pkgs/development/compilers/rust/1_42.nix b/pkgs/development/compilers/rust/1_42.nix
index 8717aaf76a23..48268656d770 100644
--- a/pkgs/development/compilers/rust/1_42.nix
+++ b/pkgs/development/compilers/rust/1_42.nix
@@ -12,6 +12,7 @@
 , newScope, callPackage
 , CoreFoundation, Security
 , llvmPackages_5
+, llvm_9
 , pkgsBuildTarget, pkgsBuildBuild
 } @ args:
 
@@ -19,19 +20,15 @@ import ./default.nix {
   rustcVersion = "1.42.0";
   rustcSha256 = "0x9lxs82may6c0iln0b908cxyn1cv7h03n5cmbx3j1bas4qzks6j";
 
+  llvm = llvm_9;
+
+  enableRustcDev = true;
+
   # Note: the version MUST be one version prior to the version we're
   # building
-  bootstrapVersion = "1.41.0";
-
-  # fetch hashes by running `print-hashes.sh 1.42.0`
-  bootstrapHashes = {
-    i686-unknown-linux-gnu = "a93a34f9cf3d35de2496352cb615b42b792eb09db3149b3a278efd2c58fa7897";
-    x86_64-unknown-linux-gnu = "343ba8ef7397eab7b3bb2382e5e4cb08835a87bff5c8074382c0b6930a41948b";
-    arm-unknown-linux-gnueabihf = "d0b33fcc97eeb96d716b30573c7e66affdf9077ecdecb30df2498b49f8284047";
-    armv7-unknown-linux-gnueabihf = "3c8e787fb4f4f304a065e78c38010f0b5722d809f9dafb0e904084bf0f54f7be";
-    aarch64-unknown-linux-gnu = "79ddfb5e2563d0ee09a567fbbe121a2aed3c3bc61255b2787f2dd42183a10f27";
-    i686-apple-darwin = "628134b3fbaf5c0e7a25bd9a2b8d25f6e68bb256c8b04a3332ec979f5a1cd339";
-    x86_64-apple-darwin = "b6504003ab70b11f278e0243a43ba9d6bf75e8ad6819b4058a2b6e3991cc8d7a";
+  bootstrapRustPackages = {
+    rustc = buildPackages.rust_1_41.packages.stable.rustc;
+    cargo = buildPackages.rust_1_41.packages.stable.cargo;
   };
 
   selectRustPackage = pkgs: pkgs.rust_1_42;
@@ -41,4 +38,6 @@ import ./default.nix {
   ];
 }
 
-(builtins.removeAttrs args [ "fetchpatch" ])
+(builtins.removeAttrs args [ "fetchpatch" "llvm_9" ])
+
+
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 9ae7e51e5fef..79095729ea44 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -15,88 +15,88 @@ let
     = "rustc,rust-std-${platform}"
     + (optionalString bootstrapping ",cargo")
     ;
-in
-
-rec {
-  rustc = stdenv.mkDerivation {
-    name = "rustc-${versionType}-${version}";
-
-    inherit version;
-    inherit src;
-
-    meta = with stdenv.lib; {
-      homepage = "http://www.rust-lang.org/";
-      description = "A safe, concurrent, practical language";
-      maintainers = with maintainers; [ qknight ];
-      license = [ licenses.mit licenses.asl20 ];
+in {
+  packages = rec {
+    rustc = stdenv.mkDerivation {
+      name = "rustc-${versionType}-${version}";
+  
+      inherit version;
+      inherit src;
+  
+      meta = with stdenv.lib; {
+        homepage = "http://www.rust-lang.org/";
+        description = "A safe, concurrent, practical language";
+        maintainers = with maintainers; [ qknight ];
+        license = [ licenses.mit licenses.asl20 ];
+      };
+  
+      buildInputs = [ bash ]
+        ++ stdenv.lib.optional stdenv.isDarwin Security;
+  
+      postPatch = ''
+        patchShebangs .
+      '';
+  
+      installPhase = ''
+        ./install.sh --prefix=$out \
+          --components=${installComponents}
+  
+        ${optionalString (stdenv.isLinux && bootstrapping) ''
+          patchelf \
+            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+            "$out/bin/rustc"
+          patchelf \
+            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+            "$out/bin/rustdoc"
+          patchelf \
+            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+            "$out/bin/cargo"
+        ''}
+  
+        # Do NOT, I repeat, DO NOT use `wrapProgram` on $out/bin/rustc
+        # (or similar) here. It causes strange effects where rustc loads
+        # the wrong libraries in a bootstrap-build causing failures that
+        # are very hard to track down. For details, see
+        # https://github.com/rust-lang/rust/issues/34722#issuecomment-232164943
+      '';
+  
+      setupHooks = ./setup-hook.sh;
     };
-
-    buildInputs = [ bash ]
-      ++ stdenv.lib.optional stdenv.isDarwin Security;
-
-    postPatch = ''
-      patchShebangs .
-    '';
-
-    installPhase = ''
-      ./install.sh --prefix=$out \
-        --components=${installComponents}
-
-      ${optionalString (stdenv.isLinux && bootstrapping) ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustc"
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustdoc"
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/cargo"
-      ''}
-
-      # Do NOT, I repeat, DO NOT use `wrapProgram` on $out/bin/rustc
-      # (or similar) here. It causes strange effects where rustc loads
-      # the wrong libraries in a bootstrap-build causing failures that
-      # are very hard to track down. For details, see
-      # https://github.com/rust-lang/rust/issues/34722#issuecomment-232164943
-    '';
-
-    setupHooks = ./setup-hook.sh;
-  };
-
-  cargo = stdenv.mkDerivation {
-    name = "cargo-${versionType}-${version}";
-
-    inherit version;
-    inherit src;
-
-    meta = with stdenv.lib; {
-      homepage = "http://www.rust-lang.org/";
-      description = "A safe, concurrent, practical language";
-      maintainers = with maintainers; [ qknight ];
-      license = [ licenses.mit licenses.asl20 ];
+  
+    cargo = stdenv.mkDerivation {
+      name = "cargo-${versionType}-${version}";
+  
+      inherit version;
+      inherit src;
+  
+      meta = with stdenv.lib; {
+        homepage = "http://www.rust-lang.org/";
+        description = "A safe, concurrent, practical language";
+        maintainers = with maintainers; [ qknight ];
+        license = [ licenses.mit licenses.asl20 ];
+      };
+  
+      buildInputs = [ makeWrapper bash ]
+        ++ stdenv.lib.optional stdenv.isDarwin Security;
+  
+      postPatch = ''
+        patchShebangs .
+      '';
+  
+      installPhase = ''
+        patchShebangs ./install.sh
+        ./install.sh --prefix=$out \
+          --components=cargo
+  
+        ${optionalString (stdenv.isLinux && bootstrapping) ''
+          patchelf \
+            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+            "$out/bin/cargo"
+        ''}
+  
+        wrapProgram "$out/bin/cargo" \
+          --suffix PATH : "${rustc}/bin"
+      '';
     };
-
-    buildInputs = [ makeWrapper bash ]
-      ++ stdenv.lib.optional stdenv.isDarwin Security;
-
-    postPatch = ''
-      patchShebangs .
-    '';
-
-    installPhase = ''
-      patchShebangs ./install.sh
-      ./install.sh --prefix=$out \
-        --components=cargo
-
-      ${optionalString (stdenv.isLinux && bootstrapping) ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/cargo"
-      ''}
-
-      wrapProgram "$out/bin/cargo" \
-        --suffix PATH : "${rustc}/bin"
-    '';
   };
 }
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 65614b9480e7..53a368233a4f 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -3,12 +3,16 @@
 , CoreFoundation, Security
 }:
 
+let
+  rustTargetPrefix = if (builtins.compareVersions rustc.version "1.32.0") >= 0 then "" else "src/";
+in
 rustPlatform.buildRustPackage {
   name = "cargo-${rustc.version}";
   inherit (rustc) version src;
 
+  inherit rustTargetPrefix;
   # the rust source tarball already has all the dependencies vendored, no need to fetch them again
-  cargoVendorDir = "vendor";
+  cargoVendorDir = "${rustTargetPrefix}vendor";
   preBuild = "pushd src/tools/cargo";
   postBuild = "popd";
 
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index d08b63dd643f..472f3750c385 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -1,10 +1,11 @@
 { rustcVersion
 , rustcSha256
 , enableRustcDev ? true
-, bootstrapVersion
-, bootstrapHashes
+, bootstrapRustPackages
 , selectRustPackage
 , rustcPatches ? []
+, rustcPreConfigure ? null
+, llvm
 }:
 { stdenv, lib
 , buildPackages
@@ -53,18 +54,9 @@
   # cycles / purify builds). In this way, nixpkgs would be in control of all
   # bootstrapping.
   packages = {
-    prebuilt = callPackage ./bootstrap.nix {
-      version = bootstrapVersion;
-      hashes = bootstrapHashes;
-    };
     stable = lib.makeScope newScope (self: let
-      # Like `buildRustPackages`, but may also contain prebuilt binaries to
-      # break cycle. Just like `bootstrapTools` for nixpkgs as a whole,
-      # nothing in the final package set should refer to this.
-      bootstrapRustPackages = self.buildRustPackages.overrideScope' (_: _:
-        lib.optionalAttrs (stdenv.buildPlatform == stdenv.hostPlatform)
-          (selectRustPackage buildPackages).packages.prebuilt);
       bootRustPlatform = makeRustPlatform bootstrapRustPackages;
+
     in {
       # Packages suitable for build-time, e.g. `build.rs`-type stuff.
       buildRustPackages = (selectRustPackage buildPackages).packages.stable;
@@ -75,6 +67,9 @@
         sha256 = rustcSha256;
         inherit enableRustcDev;
 
+        inherit llvm;
+
+        preConfigure = rustcPreConfigure;
         patches = rustcPatches;
 
         # Use boot package set to break cycle
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 40de5f61e034..1178de7a65d5 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -1,6 +1,6 @@
 { stdenv, removeReferencesTo, pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget
 , fetchurl, file, python3
-, llvm_9, darwin, cmake, rust, rustPlatform
+, llvm, darwin, cmake, rust, rustPlatform
 , pkgconfig, openssl
 , which, libffi
 , withBundledLLVM ? false
@@ -8,18 +8,19 @@
 , version
 , sha256
 , patches ? []
+, preConfigure ? null
 }:
 
 let
   inherit (stdenv.lib) optionals optional optionalString;
   inherit (darwin.apple_sdk.frameworks) Security;
 
-  llvmSharedForBuild = pkgsBuildBuild.llvm_9.override { enableSharedLibraries = true; };
-  llvmSharedForHost = pkgsBuildHost.llvm_9.override { enableSharedLibraries = true; };
-  llvmSharedForTarget = pkgsBuildTarget.llvm_9.override { enableSharedLibraries = true; };
+  llvmSharedForBuild = llvm.override { enableSharedLibraries = true; };
+  llvmSharedForHost = llvm.override { enableSharedLibraries = true; };
+  llvmSharedForTarget = llvm.override { enableSharedLibraries = true; };
 
   # For use at runtime
-  llvmShared = llvm_9.override { enableSharedLibraries = true; };
+  llvmShared = llvm.override { enableSharedLibraries = true; };
 in stdenv.mkDerivation rec {
   pname = "rustc";
   inherit version;
@@ -94,6 +95,8 @@ in stdenv.mkDerivation rec {
     "--enable-profiler" # build libprofiler_builtins
   ];
 
+  inherit preConfigure;
+
   # The bootstrap.py will generated a Makefile that then executes the build.
   # The BOOTSTRAP_ARGS used by this Makefile must include all flags to pass
   # to the bootstrap builder.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c1cbf133b7b..c3d8415c5016 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8970,9 +8970,57 @@ in
   rust_1_42 = callPackage ../development/compilers/rust/1_42.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
+  rust_1_41 = callPackage ../development/compilers/rust/1_41.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_40 = callPackage ../development/compilers/rust/1_40.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_39 = callPackage ../development/compilers/rust/1_39.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_38 = callPackage ../development/compilers/rust/1_38.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_37 = callPackage ../development/compilers/rust/1_37.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_36 = callPackage ../development/compilers/rust/1_36.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_35 = callPackage ../development/compilers/rust/1_35.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_34 = callPackage ../development/compilers/rust/1_34.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_33 = callPackage ../development/compilers/rust/1_33.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_32 = callPackage ../development/compilers/rust/1_32.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_31 = callPackage ../development/compilers/rust/1_31.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+  rust_1_30 = callPackage ../development/compilers/rust/1_30.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
   rust = rust_1_42;
 
   rustPackages_1_42 = rust_1_42.packages.stable;
+  rustPackages_1_41 = rust_1_41.packages.stable;
+  rustPackages_1_40 = rust_1_40.packages.stable;
+  rustPackages_1_39 = rust_1_39.packages.stable;
+  rustPackages_1_38 = rust_1_38.packages.stable;
+  rustPackages_1_37 = rust_1_37.packages.stable;
+  rustPackages_1_36 = rust_1_36.packages.stable;
+  rustPackages_1_35 = rust_1_35.packages.stable;
+  rustPackages_1_34 = rust_1_34.packages.stable;
+  rustPackages_1_33 = rust_1_33.packages.stable;
+  rustPackages_1_32 = rust_1_32.packages.stable;
+  rustPackages_1_31 = rust_1_31.packages.stable;
+  rustPackages_1_30 = rust_1_30.packages.stable;
   rustPackages = rustPackages_1_42;
 
   inherit (rustPackages) cargo clippy rustc rustPlatform;
