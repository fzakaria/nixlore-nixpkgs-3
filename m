From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] cargo-tauri: fix test with Rust 1.100
Date: Sat, 12 Dec 2026 15:19:56 +0000
Message-ID: <601400.patch.6f479fd54e04@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6f479fd54e04538d210bba6291cb02d43054ee91
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151956.16fVuAaFoll_gwoTg25DiYOUY-Pkik7qgd3hCjrNhU8@z>

---
 pkgs/by-name/ca/cargo-tauri/cargo-1.100.patch | 13 +++++++++++++
 pkgs/by-name/ca/cargo-tauri/package.nix       |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-tauri/cargo-1.100.patch

diff --git a/pkgs/by-name/ca/cargo-tauri/cargo-1.100.patch b/pkgs/by-name/ca/cargo-tauri/cargo-1.100.patch
new file mode 100644
index 000000000000..a0ca4d0fbb44
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-tauri/cargo-1.100.patch
@@ -0,0 +1,13 @@
+diff --git a/crates/tauri-cli/tests/init.rs b/crates/tauri-cli/tests/init.rs
+index 6022d1a56..8234a6eb6 100644
+--- a/crates/tauri-cli/tests/init.rs
++++ b/crates/tauri-cli/tests/init.rs
+@@ -13,7 +13,7 @@ fn init_non_interactive_works() {
+   // Determine the path to the cargo-tauri binary.
+   // The test binary is in target/debug/deps/, so we navigate up to target/debug/
+   let current_exe = std::env::current_exe().unwrap();
+-  let target_debug = current_exe.parent().unwrap().parent().unwrap();
++  let target_debug = current_exe.parent().unwrap().parent().unwrap().parent().unwrap().parent().unwrap().parent().unwrap();
+   let cargo_tauri = if cfg!(windows) {
+     target_debug.join("cargo-tauri.exe")
+   } else {
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 4d8f04b1f72f..ecdb280dc8d5 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -54,6 +54,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Linux bundles would download a prebuilt asset:// GStreamer plugin; apps get
     # nixpkgs' build of it through the hook's wrapper instead.
     ./skip-gst-plugin-download.patch
+    # https://github.com/tauri-apps/tauri/issues/16805
+    ./cargo-1.100.patch
   ];
 
   cargoBuildFlags = [
