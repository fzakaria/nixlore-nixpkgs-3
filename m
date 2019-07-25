From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rustracer: 2.0.14 -> 2.1.22
Date: Thu, 25 Jul 2019 12:02:35 +0000
Message-ID: <65369.patch.afbf54d41b51@nixpkgs.nixlore.dev>
In-Reply-To: <65369@nixpkgs.nixlore.dev>
References: <65369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65369/commits/afbf54d41b51085f9b71cd3695e8346f807f25c2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/racer/default.nix | 14 +++++++-------
 .../tools/rust/racer/rust-src.patch           | 19 +++++++++++--------
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/rust/racer/default.nix b/pkgs/development/tools/rust/racer/default.nix
index fabd61018afe..8e281bd7c515 100644
--- a/pkgs/development/tools/rust/racer/default.nix
+++ b/pkgs/development/tools/rust/racer/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper, substituteAll }:
+{ stdenv, fetchFromGitHub, rustPlatform, rustNightlyPlatform, makeWrapper, substituteAll }:
 
-rustPlatform.buildRustPackage rec {
+rustNightlyPlatform.buildRustPackage rec {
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
 
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     })
     ./ignore-tests.patch
   ];
-  doCheck = true;
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = "A utility intended to provide Rust code completion for editors and IDEs";
diff --git a/pkgs/development/tools/rust/racer/rust-src.patch b/pkgs/development/tools/rust/racer/rust-src.patch
index 2e794ac88874..d92e6ea768f4 100644
--- a/pkgs/development/tools/rust/racer/rust-src.patch
+++ b/pkgs/development/tools/rust/racer/rust-src.patch
@@ -1,10 +1,13 @@
---- source.org/src/racer/util.rs	1970-01-01 01:00:01.000000000 +0100
-+++ source/src/racer/util.rs	2017-11-15 16:50:12.904216242 +0000
-@@ -384,6 +384,7 @@
+diff --git a/src/racer/util.rs b/src/racer/util.rs
+index 183e979..b1fc97c 100644
+--- a/src/racer/util.rs
++++ b/src/racer/util.rs
+@@ -516,7 +516,7 @@ pub fn get_rust_src_path() -> Result<path::PathBuf, RustSrcPathError> {
+ 
      debug!("Nope. Trying default paths: /usr/local/src/rust/src and /usr/src/rust/src");
  
-     let default_paths = [
-+        "@rustcSrc@",
-         "/usr/local/src/rust/src",
-         "/usr/src/rust/src",
-     ];
+-    let default_paths = ["/usr/local/src/rust/src", "/usr/src/rust/src"];
++    let default_paths = ["@rustSrc@", "/usr/local/src/rust/src", "/usr/src/rust/src"];
+ 
+     for path in &default_paths {
+         if let Ok(path) = validate_rust_src_path(path::PathBuf::from(path)) {
