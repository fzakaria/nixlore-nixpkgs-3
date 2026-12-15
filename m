From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustnet: 1.6.0 -> 1.8.0
Date: Tue, 15 Dec 2026 00:03:21 +0000
Message-ID: <602573.patch.fbb1b80ac34b@nixpkgs.nixlore.dev>
In-Reply-To: <602573@nixpkgs.nixlore.dev>
References: <602573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602573/commits/fbb1b80ac34b164babf49e589826c08c979b90c4
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustnet/bump-libbpf-rs.patch | 136 +++++++++++++++++++
 pkgs/by-name/ru/rustnet/package.nix          |  46 +++++--
 2 files changed, 171 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ru/rustnet/bump-libbpf-rs.patch

diff --git a/pkgs/by-name/ru/rustnet/bump-libbpf-rs.patch b/pkgs/by-name/ru/rustnet/bump-libbpf-rs.patch
new file mode 100644
index 000000000000..5f6f90afdc6c
--- /dev/null
+++ b/pkgs/by-name/ru/rustnet/bump-libbpf-rs.patch
@@ -0,0 +1,136 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 2ffccbd..9076dff 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -139,7 +139,7 @@ dependencies = [
+  "objc2-foundation",
+  "parking_lot",
+  "percent-encoding",
+- "windows-sys 0.52.0",
++ "windows-sys 0.61.2",
+  "wl-clipboard-rs",
+  "x11rb",
+ ]
+@@ -895,7 +895,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
+ dependencies = [
+  "libc",
+- "windows-sys 0.52.0",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+@@ -1404,9 +1404,9 @@ checksum = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
+ 
+ [[package]]
+ name = "libbpf-cargo"
+-version = "0.27.2"
++version = "0.28.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "78da1f54d4070442b5911ea2ace04f0b102ef162a5f2aaaa51ba59b6dc3863fe"
++checksum = "ffcb63bd55f0bed2f07ace77f8f85042ca7c8b01504dc42b055da3dda8ff6fe8"
+ dependencies = [
+  "anyhow",
+  "cargo_metadata",
+@@ -1422,9 +1422,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "libbpf-rs"
+-version = "0.27.2"
++version = "0.28.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "ffef943d6690772a293abe80412ca438c227867cac93448af2518166df1b1a7b"
++checksum = "9da48d85cce7ed37ef69a6d0d1586269c1b4cb5ab95db383054d40fd765285c1"
+ dependencies = [
+  "bitflags 2.13.2",
+  "libbpf-sys",
+@@ -1434,13 +1434,11 @@ dependencies = [
+ 
+ [[package]]
+ name = "libbpf-sys"
+-version = "1.7.0+v1.7.0"
++version = "2.0.0+v1.8.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a109478760b2900aa2a6f2087e9d0de1d9c535b1758602af2845d5d2ccfaed7c"
++checksum = "3eb44a2e2d6aed9e366ebb27d1a2f230d61b4776795923b9aa05b0f699108fec"
+ dependencies = [
+  "cc",
+- "nix 0.31.3",
+- "pkg-config",
+ ]
+ 
+ [[package]]
+@@ -1640,18 +1638,6 @@ dependencies = [
+  "memoffset",
+ ]
+ 
+-[[package]]
+-name = "nix"
+-version = "0.31.3"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "cf20d2fde8ff38632c426f1165ed7436270b44f199fc55284c38276f9db47c3d"
+-dependencies = [
+- "bitflags 2.13.2",
+- "cfg-if",
+- "cfg_aliases",
+- "libc",
+-]
+-
+ [[package]]
+ name = "nix"
+ version = "0.32.0"
+@@ -1946,7 +1932,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7d8fae84b431384b68627d0f9b3b1245fcf9f46f6c0e3dc902e9dce64edd1967"
+ dependencies = [
+  "libc",
+- "windows-sys 0.36.1",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+@@ -2562,7 +2548,7 @@ dependencies = [
+  "errno 0.3.14",
+  "libc",
+  "linux-raw-sys",
+- "windows-sys 0.52.0",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+@@ -2983,7 +2969,7 @@ dependencies = [
+  "getrandom 0.4.3",
+  "once_cell",
+  "rustix",
+- "windows-sys 0.52.0",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+@@ -3631,7 +3617,7 @@ version = "0.1.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "c2a7b1c03c876122aa43f3020e6c3c3ee5c05081c9a00739faf7503aeba10d22"
+ dependencies = [
+- "windows-sys 0.52.0",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+diff --git a/crates/rustnet-host/Cargo.toml b/crates/rustnet-host/Cargo.toml
+index f9898ca..080f863 100644
+--- a/crates/rustnet-host/Cargo.toml
++++ b/crates/rustnet-host/Cargo.toml
+@@ -30,7 +30,7 @@ libc.workspace = true
+ 
+ [target.'cfg(target_os = "linux")'.dependencies]
+ procfs = "0.18"
+-libbpf-rs = { version = "0.27", optional = true }
++libbpf-rs = { version = "0.28", optional = true }
+ 
+ [target.'cfg(windows)'.dependencies]
+ ferrisetw = "1.2"
+@@ -46,4 +46,4 @@ windows = { workspace = true, features = [
+ anyhow.workspace = true
+ 
+ [target.'cfg(target_os = "linux")'.build-dependencies]
+-libbpf-cargo = { version = "0.27", optional = true }
++libbpf-cargo = { version = "0.28", optional = true }
diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
index d0857cfc0b20..1e62c3ec840e 100644
--- a/pkgs/by-name/ru/rustnet/package.nix
+++ b/pkgs/by-name/ru/rustnet/package.nix
@@ -11,26 +11,30 @@
   libpcap,
   clangStdenv,
 }:
-let
+
+rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
   pname = "rustnet";
-  version = "1.6.0";
-in
-rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
-  inherit pname version;
+  version = "1.8.0";
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "domcyrus";
     repo = "rustnet";
-    tag = "v${version}";
-    hash = "sha256-TobP3K5f3eL/lxi+sawt/i0WWbYrLows/JN+EdKdeLo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bUgw1pNtT9vVbiSWlqEactK4mIqlT73grRzX2KQbQ3M=";
   };
 
-  cargoHash = "sha256-RURFa1Vep+qa7MP9N/mJZbCJqN1dzqhhTZ6RMSl1BTI=";
+  cargoHash = "sha256-CW1AGSxFqR2AgHg0MVEHAYRi160NHOzKqUD86W3Jgyk=";
+
+  cargoPatches = [
+    # bumps libbpf-rs to 0.28.0 for libbpf 1.8.0
+    # remove when https://github.com/domcyrus/rustnet/pull/812 is merged
+    ./bump-libbpf-rs.patch
+  ];
 
   nativeBuildInputs = [
     pkg-config
-    versionCheckHook
   ];
 
   buildInputs = [
@@ -54,17 +58,37 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
   checkFlags = [
     "--skip=network::platform::linux::interface_stats::tests::test_get_all_stats"
     "--skip=network::platform::linux::interface_stats::tests::test_list_interfaces"
+    # failing due to file permissions
+    "--skip=app::output::staged_tests::descriptor_collision_preserves_existing_contents"
+    "--skip=app::output::staged_tests::distinct_outputs_append_logs_and_truncate_capture_files"
+    "--skip=app::output::staged_tests::distinct_stdout_remains_writable_after_output_preparation"
+    "--skip=app::output::staged_tests::later_open_failure_preserves_every_existing_output"
+    "--skip=app::output::staged_tests::new_case_aliases_do_not_truncate_an_earlier_output"
+    "--skip=app::output::staged_tests::new_unicode_aliases_do_not_truncate_an_earlier_output"
+    "--skip=app::output::staged_tests::opened_stdout_collisions_preserve_every_artifact"
+    "--skip=app::output::tests::appends_rather_than_truncates"
+    "--skip=app::output::tests::creates_file_with_0600_permissions"
+    "--skip=app::output::tests::refuses_symlinked_path"
+    "--skip=app::output::tests::rejects_hard_linked_outputs"
+    "--skip=app::output::tests::retained_descriptor_survives_inaccessible_parent"
+    "--skip=app::output::tests::tightens_permissions_on_an_existing_file"
+    "--skip=app::output::unix::tests::diagnostic_file_is_exclusive_and_preserves_planted_content"
+    "--skip=app::output::unix::tests::retained_parent_descriptor_survives_directory_swap"
+    "--skip=app::output::unix::tests::search_only_ancestor_allows_output_and_diagnostic_creation"
   ];
 
+  nativeCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "High-performance, cross-platform network monitoring terminal UI tool built with Rust";
     homepage = "https://github.com/domcyrus/rustnet";
-    changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${version}";
+    changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dvaerum ];
     mainProgram = "rustnet";
     platforms = lib.platforms.linux;
   };
-}
+})
