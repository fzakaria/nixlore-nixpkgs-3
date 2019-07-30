From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustracer: 2.0.14 -> 2.1.22
Date: Tue, 30 Jul 2019 05:12:04 +0000
Message-ID: <65596.patch.530e6004ef7a@nixpkgs.nixlore.dev>
In-Reply-To: <65596@nixpkgs.nixlore.dev>
References: <65596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65596/commits/530e6004ef7abf969e5db7365ecbb45f94e3e5e7
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/racer/default.nix | 39 ++++++++++++-------
 .../tools/rust/racer/ignore-tests.patch       | 22 -----------
 .../tools/rust/racer/rust-src.patch           | 10 -----
 3 files changed, 25 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/racer/ignore-tests.patch
 delete mode 100644 pkgs/development/tools/rust/racer/rust-src.patch

diff --git a/pkgs/development/tools/rust/racer/default.nix b/pkgs/development/tools/rust/racer/default.nix
index fabd61018afe..c63caaf4850c 100644
--- a/pkgs/development/tools/rust/racer/default.nix
+++ b/pkgs/development/tools/rust/racer/default.nix
@@ -2,30 +2,41 @@
 
 rustPlatform.buildRustPackage rec {
   name = "racer-${version}";
-  version = "2.0.14";
+  version = "2.1.22";
 
   src = fetchFromGitHub {
     owner = "racer-rust";
     repo = "racer";
-    rev = version;
-    sha256 = "0kgax74qa09axq7b175ph3psprgidwgsml83wm1qwdq16gpxiaif";
+    rev = "v${version}";
+    sha256 = "1n808h4jqxkvpjwmj8jgi4y5is5zvr8vn42mwb3yi13mix32cysa";
   };
 
-  cargoSha256 = "119xfkglpfq26bz411rjj31i088vr0847p571cxph5v3dfxbgz4y";
+  cargoSha256 = "0njaa9vk2i9g1c6sq20b7ls97nl532rfv3is7d8dwz51nrwk6jxs";
 
   buildInputs = [ makeWrapper ];
 
-  preCheck = ''
-    export RUST_SRC_PATH="${rustPlatform.rustcSrc}"
+  # a nightly compiler is required unless we use this cheat code.
+  RUSTC_BOOTSTRAP=1;
+
+  RUST_SRC_PATH = rustPlatform.rustcSrc;
+  postInstall = ''
+    wrapProgram $out/bin/racer --set-default RUST_SRC_PATH $rustcSrc
+  '';
+
+  checkPhase = ''
+    cargo test -- \
+      --skip nameres::test_do_file_search_std \
+      --skip util::test_get_rust_src_path_rustup_ok \
+      --skip util::test_get_rust_src_path_not_rust_source_tree \
+      --skip extern --skip completes_pub_fn --skip find_crate_doc \
+      --skip follows_use_local_package --skip follows_use_for_reexport \
+      --skip follows_rand_crate --skip get_completion_in_example_dir
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/racer --version
   '';
-  patches = [
-    (substituteAll {
-      src = ./rust-src.patch;
-      inherit (rustPlatform) rustcSrc;
-    })
-    ./ignore-tests.patch
-  ];
-  doCheck = true;
 
   meta = with stdenv.lib; {
     description = "A utility intended to provide Rust code completion for editors and IDEs";
diff --git a/pkgs/development/tools/rust/racer/ignore-tests.patch b/pkgs/development/tools/rust/racer/ignore-tests.patch
deleted file mode 100644
index 021217b4094e..000000000000
--- a/pkgs/development/tools/rust/racer/ignore-tests.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff -Naur --strip-trailing-cr source.org/src/racer/nameres.rs source/src/racer/nameres.rs
---- source.org/src/racer/nameres.rs	2017-11-15 20:37:38.571644733 +0000
-+++ source/src/racer/nameres.rs	2017-11-15 20:23:20.521324031 +0000
-@@ -577,6 +577,7 @@
-     out.into_iter()
- }
- 
-+#[ignore]
- #[test]
- fn test_do_file_search() {
-     let cache = core::FileCache::default();
-diff -Naur --strip-trailing-cr source.org/src/racer/util.rs source/src/racer/util.rs
---- source.org/src/racer/util.rs	2017-11-15 19:37:55.095344120 +0000
-+++ source/src/racer/util.rs	2017-11-15 20:22:53.746624158 +0000
-@@ -475,6 +475,7 @@
- 
- }
- 
-+#[ignore]
- #[test]
- fn test_get_rust_src_path_missing() {
-     use std::env;
diff --git a/pkgs/development/tools/rust/racer/rust-src.patch b/pkgs/development/tools/rust/racer/rust-src.patch
deleted file mode 100644
index 2e794ac88874..000000000000
--- a/pkgs/development/tools/rust/racer/rust-src.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- source.org/src/racer/util.rs	1970-01-01 01:00:01.000000000 +0100
-+++ source/src/racer/util.rs	2017-11-15 16:50:12.904216242 +0000
-@@ -384,6 +384,7 @@
-     debug!("Nope. Trying default paths: /usr/local/src/rust/src and /usr/src/rust/src");
- 
-     let default_paths = [
-+        "@rustcSrc@",
-         "/usr/local/src/rust/src",
-         "/usr/src/rust/src",
-     ];
