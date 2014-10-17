From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP rust packaging
Date: Fri, 17 Oct 2014 12:53:31 +0000
Message-ID: <4568.patch.97d846eebb65@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568/commits/97d846eebb65d2526a732eaf316267ae71260f78
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix           | 31 +++++++++++++++++++
 pkgs/build-support/rust/fetch-builder.sh      | 17 ++++++++++
 pkgs/build-support/rust/fetchcargo.nix        | 19 ++++++++++++
 pkgs/build-support/rust/nix-prefetch-cargo    | 20 ++++++++++++
 .../tools/build-managers/cargo/default.nix    | 20 ++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +++++
 rust-example.nix                              | 12 +++++++
 7 files changed, 127 insertions(+)
 create mode 100644 pkgs/build-support/rust/default.nix
 create mode 100644 pkgs/build-support/rust/fetch-builder.sh
 create mode 100644 pkgs/build-support/rust/fetchcargo.nix
 create mode 100755 pkgs/build-support/rust/nix-prefetch-cargo
 create mode 100644 pkgs/development/tools/build-managers/cargo/default.nix
 create mode 100644 rust-example.nix

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
new file mode 100644
index 000000000000..b1739b3d1276
--- /dev/null
+++ b/pkgs/build-support/rust/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, cacert, cargo, rustc }:
+{ name, src, sha256, buildInputs ? [] }:
+
+let
+  fetchcargo = import ./fetchcargo.nix { inherit stdenv cacert cargo; };
+  deps = fetchcargo { inherit name src sha256; };
+
+in stdenv.mkDerivation {
+  inherit name src;
+
+  buildInputs = [ cargo rustc ] ++ buildInputs;
+
+  configurePhase = "true";
+
+  buildPhase = ''
+    echo "Using cargo deps from ${deps}"
+    cp -r ${deps} deps
+    chmod +w deps -R
+    export HOME=$(realpath deps)
+    echo "Running cargo build"
+    cargo build --release
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    for f in $(find target/release -maxdepth 1 -type f); do
+      cp $f $out/bin
+    done;
+  '';
+
+}
\ No newline at end of file
diff --git a/pkgs/build-support/rust/fetch-builder.sh b/pkgs/build-support/rust/fetch-builder.sh
new file mode 100644
index 000000000000..faa17e653289
--- /dev/null
+++ b/pkgs/build-support/rust/fetch-builder.sh
@@ -0,0 +1,17 @@
+source $stdenv/setup
+
+# cargo-fetch needs to write to Cargo.lock, even to do nothing. We
+# create a fake checkout with symlinks and and editable Cargo.lock.
+mkdir copy
+cd copy
+for f in $(ls $src); do
+  ln -s $src/"$f" .
+done
+rm Cargo.lock
+cp $src/Cargo.lock .
+chmod +w Cargo.lock
+
+$fetcher . $out
+
+cd ..
+rm -rf copy
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
new file mode 100644
index 000000000000..532d35315762
--- /dev/null
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -0,0 +1,19 @@
+{ stdenv, cacert, cargo}:
+{ name, src, sha256 }:
+
+stdenv.mkDerivation {
+  name = "${name}-fetch";
+  buildInputs = [ cargo ];
+  builder = ./fetch-builder.sh;
+  fetcher = ./nix-prefetch-cargo;
+  inherit src;
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = sha256;
+
+  SSL_CERT_FILE = "${cacert}/etc/ca-bundle.crt";
+
+  impureEnvVars = [ "http_proxy" "https_proxy" "ftp_proxy" "all_proxy" "no_proxy" ];
+  preferLocalBuild = true;
+}
\ No newline at end of file
diff --git a/pkgs/build-support/rust/nix-prefetch-cargo b/pkgs/build-support/rust/nix-prefetch-cargo
new file mode 100755
index 000000000000..45f0dbffbc69
--- /dev/null
+++ b/pkgs/build-support/rust/nix-prefetch-cargo
@@ -0,0 +1,20 @@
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
diff --git a/pkgs/development/tools/build-managers/cargo/default.nix b/pkgs/development/tools/build-managers/cargo/default.nix
new file mode 100644
index 000000000000..4e715f9ea9b4
--- /dev/null
+++ b/pkgs/development/tools/build-managers/cargo/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, fetchgit, zlib, pkgconfig, openssl, cmake, buildRustPackage }:
+
+/* Cargo binary snapshot */
+
+with ((import ./common.nix) { inherit stdenv fetchurl zlib; });
+
+buildRustPackage {
+  name = "cargo";
+  src = fetchgit {
+    url = "https://github.com/rust-lang/cargo.git";
+    rev = "0881adf3eef5283bdfc006a23ea907b6529b0027";
+    sha256 = "1a37p2v8ic7qzjf831j1ri11r1d9lnr1d0cjfmgw4xjrxghsljdb";
+  };
+  sha256 = "1w6nbz60n7dk3shnxyn864r0xhsdz3lvh1yw0226lwqvykxmnmyx";
+
+  buildInputs = [ pkgconfig openssl cmake zlib ];
+
+  #RUST_PATH = "${zlibStatic}/lib";
+
+} // { inherit meta; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68712a254ed4..7594f108132f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -255,6 +255,12 @@ let
     { substitutions = { inherit autoconf automake libtool; }; }
     ../build-support/setup-hooks/autoreconf.sh;
 
+  buildRustPackage = import ../build-support/rust {
+    inherit stdenv cacert;
+    cargo = cargoSnapshot;
+    rustc = rustcMaster;
+  };
+
   buildEnv = import ../build-support/buildenv {
     inherit (pkgs) runCommand perl;
   };
@@ -4362,6 +4368,8 @@ let
 
   byacc = callPackage ../development/tools/parsing/byacc { };
 
+  cargo = callPackage ../development/tools/build-managers/cargo { };
+
   cargoSnapshot = callPackage ../development/tools/build-managers/cargo/snapshot.nix { };
 
   casperjs = callPackage ../development/tools/casperjs { };
diff --git a/rust-example.nix b/rust-example.nix
new file mode 100644
index 000000000000..b2394ccdc4b3
--- /dev/null
+++ b/rust-example.nix
@@ -0,0 +1,12 @@
+with import <nixpkgs> { };
+
+buildRustPackage {
+  name = "filet-rs";
+  src = fetchgit {
+    url = "https://github.com/madjar/filet-rs.git";
+    rev = "09c75cf58e160df792a0de8fbe279a3bc347cf4d";
+    sha256 = "dbc75b683b6f9f7d9c771d69ff723a4c561556cb8a33f6ae6d516455bd0f8ae2";
+  };
+  sha256 = "0iggmhnsl9w1j9q81h1wwhvayy7cmfgz2v3kl8z2r91qi284plw5";
+  buildInputs = [ SDL2 ];
+}
