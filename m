From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP, new approach
Date: Fri, 17 Oct 2014 12:53:33 +0000
Message-ID: <4568.patch.d4ded1ce236d@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568/commits/d4ded1ce236d70354e4ddd5706d268222b122707
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-deps      | 22 +++++++++++++++++++
 pkgs/build-support/rust/fetchcargo.nix        | 10 ++++-----
 pkgs/build-support/rust/nix-prefetch-cargo    | 20 -----------------
 .../tools/build-managers/cargo/common.nix     |  1 +
 .../tools/build-managers/cargo/default.nix    | 22 ++++++++++---------
 .../tools/build-managers/cargo/setup-hook.sh  |  6 +++++
 pkgs/top-level/all-packages.nix               | 10 ++++++++-
 rust-example.nix                              | 12 ----------
 8 files changed, 55 insertions(+), 48 deletions(-)
 create mode 100755 pkgs/build-support/rust/fetch-cargo-deps
 delete mode 100755 pkgs/build-support/rust/nix-prefetch-cargo
 create mode 100644 pkgs/development/tools/build-managers/cargo/setup-hook.sh
 delete mode 100644 rust-example.nix

diff --git a/pkgs/build-support/rust/fetch-cargo-deps b/pkgs/build-support/rust/fetch-cargo-deps
new file mode 100755
index 000000000000..2c75276bd389
--- /dev/null
+++ b/pkgs/build-support/rust/fetch-cargo-deps
@@ -0,0 +1,22 @@
+#! /bin/sh -e
+
+src=$(realpath $1)
+out=$(realpath $2)
+
+echo "Fetching $src to $out"
+
+mkdir $out
+export HOME=$out
+cd $src
+cargo fetch --verbose
+
+# TODO: check that Cargo.lock exists, and hasn't changed
+# TODO: this should be done by cargo itself
+
+# Make it deterministic
+find $out -name .git | xargs -I {} rm -rf {}/logs {}/index {}/hooks
+# The checkout contain the path of the output himself, which is not allowed
+#rm -rf $out/.cargo/git/checkouts
+find $out -name .git | xargs -I {} sed "s|file://$out/.cargo/git|..|g" -i {}/config
+# The registry index changes all the time, so it's not deterministic
+rm -rf $out/.cargo/registry/cache
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 532d35315762..2355586a140d 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -1,11 +1,11 @@
-{ stdenv, cacert, cargo}:
-{ name, src, sha256 }:
+{ stdenv, cacert, rustc, cargo}:
+{ name ? "cargo-deps", src, sha256 }:
 
 stdenv.mkDerivation {
   name = "${name}-fetch";
-  buildInputs = [ cargo ];
+  buildInputs = [ rustc cargo ];
   builder = ./fetch-builder.sh;
-  fetcher = ./nix-prefetch-cargo;
+  fetcher = ./fetch-cargo-deps;
   inherit src;
 
   outputHashAlgo = "sha256";
@@ -16,4 +16,4 @@ stdenv.mkDerivation {
 
   impureEnvVars = [ "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy" ];
   preferLocalBuild = true;
-}
\ No newline at end of file
+}
diff --git a/pkgs/build-support/rust/nix-prefetch-cargo b/pkgs/build-support/rust/nix-prefetch-cargo
deleted file mode 100755
index 45f0dbffbc69..000000000000
--- a/pkgs/build-support/rust/nix-prefetch-cargo
+++ /dev/null
@@ -1,20 +0,0 @@
-#! /bin/sh -e
-
-src=$(realpath $1)
-out=$(realpath $2)
-
-echo "Fetching $src to $out"
-
-mkdir $out
-export HOME=$out
-cd $src
-cargo fetch --verbose
-
-# TODO: check that Cargo.lock exists, and hasn't changed
-# TODO: this should be done by cargo itself
-
-# Make it deterministic
-find $out -name .git | xargs -I {} rm -rf {}/logs {}/index {}/hooks
-# The checkout contain the path of the output himself, which is not allowed
-#rm -rf $out/.cargo/git/checkouts
-find $out -name .git | xargs -I {} sed "s|file://$out/.cargo/git|..|g" -i {}/config
diff --git a/pkgs/development/tools/build-managers/cargo/common.nix b/pkgs/development/tools/build-managers/cargo/common.nix
index 447aed275700..8024e764c5ef 100644
--- a/pkgs/development/tools/build-managers/cargo/common.nix
+++ b/pkgs/development/tools/build-managers/cargo/common.nix
@@ -41,6 +41,7 @@ rec {
                --set-rpath "${stdenv.gcc.gcc}/lib/:${stdenv.gcc.gcc}/lib64/:${zlib}/lib" \
                "$out/bin/cargo"
     '' else "");
+    setupHook = ./setup-hook.sh;
   };
 
   meta = {
diff --git a/pkgs/development/tools/build-managers/cargo/default.nix b/pkgs/development/tools/build-managers/cargo/default.nix
index 11befcc55675..a34c36582f41 100644
--- a/pkgs/development/tools/build-managers/cargo/default.nix
+++ b/pkgs/development/tools/build-managers/cargo/default.nix
@@ -1,21 +1,23 @@
-{ stdenv, fetchurl, fetchgit, zlib, pkgconfig, openssl, cmake, buildRustPackage }:
-
-/* Cargo binary snapshot */
+{ stdenv, fetchurl, fetchgit, file, curl, zlib, python, pkgconfig, openssl, cmake, rustc, fetchCargoDeps }:
 
 with ((import ./common.nix) { inherit stdenv fetchurl zlib; });
 
-buildRustPackage {
+stdenv.mkDerivation rec {
   name = "cargo";
   src = fetchgit {
     url = "https://github.com/rust-lang/cargo.git";
-    rev = "0881adf3eef5283bdfc006a23ea907b6529b0027";
-    sha256 = "1a37p2v8ic7qzjf831j1ri11r1d9lnr1d0cjfmgw4xjrxghsljdb";
+    rev = "70f5205dba9887d8dab07f72dbc507aa74b12c1f";
+    sha256 = "adb72daa9cba480e81e9c00aff3aa5f77e9c11fd10cd958b9d2eeb12cfaa60fe";
+  };
+
+  cargoDeps = fetchCargoDeps {
+    src = src;
+    sha256 = "0cnpk04raiaqwygwliaqfqwv0yvkcfsxmv6q8iflnl3hqpf88g6y";
   };
-  sha256 = "1w6nbz60n7dk3shnxyn864r0xhsdz3lvh1yw0226lwqvykxmnmyx";
 
-  buildInputs = [ pkgconfig openssl cmake zlib ];
+  buildInputs = [ file curl pkgconfig python openssl cmake zlib rustc snapshot ];
 
-  # TODO: cargo-fetch as a hook?
-  
+  configurePhase = "./configure --local-cargo=${snapshot}/bin/cargo";
+  buildPhase = "cargo build --verbose";
 
 } // { inherit meta; }
diff --git a/pkgs/development/tools/build-managers/cargo/setup-hook.sh b/pkgs/development/tools/build-managers/cargo/setup-hook.sh
new file mode 100644
index 000000000000..98158ef58bfb
--- /dev/null
+++ b/pkgs/development/tools/build-managers/cargo/setup-hook.sh
@@ -0,0 +1,6 @@
+if [[ $cargoDeps ]]; then
+   echo "Using cargo deps from $cargoDeps"
+   cp -r $cargoDeps deps
+   chmod +w deps -R
+   export HOME=$(realpath deps)
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7594f108132f..1ae4c6760cb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -261,6 +261,12 @@ let
     rustc = rustcMaster;
   };
 
+  fetchCargoDeps = import ../build-support/rust/fetchcargo.nix {
+    inherit stdenv cacert;
+    rustc = rustcMaster;
+    cargo = cargoSnapshot;
+  };
+
   buildEnv = import ../build-support/buildenv {
     inherit (pkgs) runCommand perl;
   };
@@ -4368,7 +4374,9 @@ let
 
   byacc = callPackage ../development/tools/parsing/byacc { };
 
-  cargo = callPackage ../development/tools/build-managers/cargo { };
+  cargo = callPackage ../development/tools/build-managers/cargo {
+    rustc = rustcMaster;
+  };
 
   cargoSnapshot = callPackage ../development/tools/build-managers/cargo/snapshot.nix { };
 
diff --git a/rust-example.nix b/rust-example.nix
deleted file mode 100644
index b2394ccdc4b3..000000000000
--- a/rust-example.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-with import <nixpkgs> { };
-
-buildRustPackage {
-  name = "filet-rs";
-  src = fetchgit {
-    url = "https://github.com/madjar/filet-rs.git";
-    rev = "09c75cf58e160df792a0de8fbe279a3bc347cf4d";
-    sha256 = "dbc75b683b6f9f7d9c771d69ff723a4c561556cb8a33f6ae6d516455bd0f8ae2";
-  };
-  sha256 = "0iggmhnsl9w1j9q81h1wwhvayy7cmfgz2v3kl8z2r91qi284plw5";
-  buildInputs = [ SDL2 ];
-}
