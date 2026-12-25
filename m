From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2: fix build
Date: Fri, 25 Dec 2026 10:40:00 +0000
Message-ID: <607176.patch.51efa731bbb2@nixpkgs.nixlore.dev>
In-Reply-To: <607176@nixpkgs.nixlore.dev>
References: <607176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607176/commits/51efa731bbb244443b10691fe0c58979794dcca5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../n2/n2/cargo-build-dir-layout-v2.patch       | 17 +++++++++++++++++
 pkgs/by-name/n2/n2/package.nix                  |  4 ++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/n2/n2/cargo-build-dir-layout-v2.patch

diff --git a/pkgs/by-name/n2/n2/cargo-build-dir-layout-v2.patch b/pkgs/by-name/n2/n2/cargo-build-dir-layout-v2.patch
new file mode 100644
index 000000000000..c10a7306ffc4
--- /dev/null
+++ b/pkgs/by-name/n2/n2/cargo-build-dir-layout-v2.patch
@@ -0,0 +1,17 @@
+diff --git a/tests/e2e/mod.rs b/tests/e2e/mod.rs
+index 7457577..48ba6ca 100644
+--- a/tests/e2e/mod.rs
++++ b/tests/e2e/mod.rs
+@@ -16,6 +16,12 @@ pub fn n2_binary() -> std::path::PathBuf {
+         .parent()
+         .expect("test binary directory")
+         .parent()
++        .expect("fingerprint directory")
++        .parent()
++        .expect("crate directory")
++        .parent()
++        .expect("build directory")
++        .parent()
+         .expect("binary directory")
+         .join("n2")
+ }
diff --git a/pkgs/by-name/n2/n2/package.nix b/pkgs/by-name/n2/n2/package.nix
index 9323186c3dff..d347ed9894d7 100644
--- a/pkgs/by-name/n2/n2/package.nix
+++ b/pkgs/by-name/n2/n2/package.nix
@@ -18,6 +18,10 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-LTgAaTQXW0XEbe+WS47pqSb+eU7FqjdTSO2++C3J5aM=";
 
+  patches = [
+    ./cargo-build-dir-layout-v2.patch
+  ];
+
   buildInputs = [ rust-jemalloc-sys ];
 
   meta = {
