From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riffdiff: fix build with Rust >= 1.100
Date: Fri, 25 Dec 2026 20:05:01 +0000
Message-ID: <607359.patch.d39725a9b639@nixpkgs.nixlore.dev>
In-Reply-To: <607359@nixpkgs.nixlore.dev>
References: <607359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607359/commits/d39725a9b6398268085b7d7baf4cf3a72f683e8d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/walles/riff/pull/83
---
 ...est_testdata_examples-for-Rust-1.100.patch | 50 +++++++++++++++++++
 pkgs/by-name/ri/riffdiff/package.nix          |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ri/riffdiff/0001-Fix-test_testdata_examples-for-Rust-1.100.patch

diff --git a/pkgs/by-name/ri/riffdiff/0001-Fix-test_testdata_examples-for-Rust-1.100.patch b/pkgs/by-name/ri/riffdiff/0001-Fix-test_testdata_examples-for-Rust-1.100.patch
new file mode 100644
index 000000000000..1dd265d260a7
--- /dev/null
+++ b/pkgs/by-name/ri/riffdiff/0001-Fix-test_testdata_examples-for-Rust-1.100.patch
@@ -0,0 +1,50 @@
+From 3aea9582fe2b3e116cbf777b4b3f3ebf2dacd052 Mon Sep 17 00:00:00 2001
+From: Michael Daniels <mdaniels5757@gmail.com>
+Date: Fri, 25 Dec 2026 14:53:50 -0500
+Subject: [PATCH] Fix test_testdata_examples for Rust >= 1.100
+
+This broke due to the new build layout introduced in [version 1.100](https://doc.rust-lang.org/cargo/CHANGELOG.html#cargo-1100-2026-11-12).
+
+Using CARGO_MANIFEST_DIR allows for compatiblity with Rust versions
+both before and since the changes.
+---
+ src/main.rs | 23 +----------------------
+ 1 file changed, 1 insertion(+), 22 deletions(-)
+
+diff --git a/src/main.rs b/src/main.rs
+index 5dc2964..ee9ec32 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -647,28 +647,7 @@ mod tests {
+         // Prevent this test from being affected by the user's environment
+         env::remove_var("RIFF");
+ 
+-        // Example value: `/Users/johan/src/riff/target/debug/deps/riff-7a8916c06b0d3d6c`
+-        let exe_path = std::env::current_exe().unwrap();
+-
+-        // Example value: `/Users/johan/src/riff`
+-        let mut project_path = exe_path
+-            .parent()
+-            .unwrap()
+-            .parent()
+-            .unwrap()
+-            .parent()
+-            .unwrap()
+-            .parent()
+-            .unwrap();
+-
+-        // Example value: `/Users/johan/src/riff/testdata`
+-        let mut testdata_path = project_path.join("testdata");
+-        if !testdata_path.is_dir() {
+-            // Might have been built with a target triple, try one more step up:
+-            // https://github.com/walles/riff/issues/25
+-            project_path = project_path.parent().unwrap();
+-            testdata_path = project_path.join("testdata");
+-        }
++        let testdata_path = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("testdata");
+         assert!(testdata_path.is_dir());
+ 
+         // Find all .riff-output example files
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index 66a4db394907..73238010c0cd 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-HODY43et4YYcxp2E7G414auTWh1PSWeAuKRXtltVkU4=";
   };
 
+  patches = [ ./0001-Fix-test_testdata_examples-for-Rust-1.100.patch ];
+
   cargoHash = "sha256-YhXlMDR8AdLXBKOuC5rF8l0ltrizyeZrN49AaoQwIEc=";
 
   passthru = {
