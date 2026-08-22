From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] bun: 1.4.3 -> 1.4.4
Date: Sat, 22 Aug 2026 12:53:53 +0000
Message-ID: <555390.patch.6638050706bc@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/6638050706bc7c9b160945d3f53f982897539d02
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125353.ZwfudIGHyU-N_KhiaULCOfL1CM_7K5bP6vyc6aa9JUk@z>

Set WebKit's macOS deployment target and implement Start's Default for
Rust 1.99.

https://bun.com/blog/bun-v1.4.4

Assisted-by: pi (GPT-6.1 Sol)
---
 pkgs/by-name/bu/bun-unwrapped/package.nix     |  2 +-
 .../bu/bun-unwrapped/rust-1.99-compat.patch   | 33 ++++++++++++++++--
 pkgs/by-name/bu/bun-unwrapped/sources.json    | 34 +++++++++----------
 pkgs/by-name/bu/bun-unwrapped/webkit.nix      |  1 +
 4 files changed, 50 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
index 39c705683346..a18809b0f812 100644
--- a/pkgs/by-name/bu/bun-unwrapped/package.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/package.nix
@@ -233,7 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
     # host tool discovery.
     ./support-nix-build-environment.patch
 
-    # The pinned nightly's type_info::of helper is not available in Rust 1.99.
+    # Rust 1.99 lacks type_info::of and Once's Default implementation.
     ./rust-1.99-compat.patch
 
     # Keep this bridge in sync with build() and provides() in webkit.ts.
diff --git a/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch b/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
index a37c53431e9c..990da258bf4a 100644
--- a/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
+++ b/pkgs/by-name/bu/bun-unwrapped/rust-1.99-compat.patch
@@ -1,5 +1,5 @@
 diff --git a/src/collections/lib.rs b/src/collections/lib.rs
-index 57539df..1583f64 100644
+index 22edbb9..aa28c75 100644
 --- a/src/collections/lib.rs
 +++ b/src/collections/lib.rs
 @@ -1,6 +1,7 @@
@@ -20,7 +20,7 @@ index 57539df..1583f64 100644
  
  pub mod hive_array;
 diff --git a/src/collections/multi_array_list.rs b/src/collections/multi_array_list.rs
-index fda15fa..a77e229 100644
+index 1f53d67..bdf7fa3 100644
 --- a/src/collections/multi_array_list.rs
 +++ b/src/collections/multi_array_list.rs
 @@ -47,7 +47,7 @@
@@ -83,3 +83,32 @@ index fda15fa..a77e229 100644
                          assert!(
                              Self::META[i].size == core::mem::size_of::<F>(),
                              "MultiArrayList: column type does not match field type",
+diff --git a/src/runtime/cli/lint_js.rs b/src/runtime/cli/lint_js.rs
+index e4a2a09..b6802ce 100644
+--- a/src/runtime/cli/lint_js.rs
++++ b/src/runtime/cli/lint_js.rs
+@@ -407,7 +407,6 @@ fn end_vm(frees: bool) {
+ }
+ 
+ /// Startup state that all VMs share.
+-#[derive(Default)]
+ struct Start {
+     initialize: std::sync::Once,
+     /// Set if the run won't have more than a few VMs. Stays unset if a VM starts before the files are known.
+@@ -415,6 +414,16 @@ struct Start {
+     memory: std::sync::OnceLock<usize>,
+ }
+ 
++impl Default for Start {
++    fn default() -> Self {
++        Self {
++            initialize: std::sync::Once::new(),
++            is_for_few: AtomicBool::new(false),
++            memory: std::sync::OnceLock::new(),
++        }
++    }
++}
++
+ impl Start {
+     /// [`memory_for_engines`]
+     fn memory(&self) -> usize {
diff --git a/pkgs/by-name/bu/bun-unwrapped/sources.json b/pkgs/by-name/bu/bun-unwrapped/sources.json
index 9e524d30fa4c..a6f2e292eff4 100644
--- a/pkgs/by-name/bu/bun-unwrapped/sources.json
+++ b/pkgs/by-name/bu/bun-unwrapped/sources.json
@@ -1,34 +1,34 @@
 {
-  "version": "1.4.3",
-  "revision": "c6da4a4d3010e5553438c60f6bd76d981976867c",
-  "sourceHash": "sha256-NXKOmxQHguwkGIuq9z5kFrektrxPEmFzjoBHWyOlovU=",
-  "cargoHash": "sha256-041/YqOJ8Tm5gfnRtac5yDSmdyKyQnKdO5rv8FUeOoc=",
+  "version": "1.4.4",
+  "revision": "38afee6c84fcf48c0edb2466aa4b27d287a59c30",
+  "sourceHash": "sha256-8O2D3HL+3Mp74yNzx68LT6Mc2ar4PFTwUWI8iA/idr8=",
+  "cargoHash": "sha256-+ZSnARdGQBVSmKwkmm5xgt08zOKcl9E2bHMeEAciIYQ=",
   "bootstrapAssets": {
     "aarch64-darwin": {
       "name": "bun-darwin-aarch64",
-      "hash": "sha256-gK/UwGm0am+o8+xSC+vHUKeEPkqNW5WD0prUNsAKNAM="
+      "hash": "sha256-wkDX8My5DCY6hJ/NsJt+5iYw2SE0jtaq/ahrnVd7xRA="
     },
     "aarch64-linux": {
       "name": "bun-linux-aarch64",
-      "hash": "sha256-76mBPaXtckI7+Ef5FujSxHwNd2rdlyNUAmp14Q2pqiE="
+      "hash": "sha256-uqa7NvUdblhWHgK76oJQOKnfRU9nPW13bou/hvjHhQ4="
     },
     "aarch64-linux-musl": {
       "name": "bun-linux-aarch64-musl",
-      "hash": "sha256-jeigADzCcHu1VYh+PUUOJOHt8/YF9JE5PontYaiFNCA="
+      "hash": "sha256-V/AbAqxxE8Yck18o84wuq4SePJcNqyH4tkCoex72UAk="
     },
     "x86_64-linux": {
       "name": "bun-linux-x64-baseline",
-      "hash": "sha256-H8LtrIQxApCeOhvh2NmALMYHHPB05n6IIx9P/g+LOXs="
+      "hash": "sha256-4ERutVmVdy65iUvrrppr42jZhai5Jx7hJEhvmUbu3XY="
     },
     "x86_64-linux-musl": {
       "name": "bun-linux-x64-musl-baseline",
-      "hash": "sha256-S1sLVQP26/FRYejFbrWiYxNMBc2YqG3BHuQ6xb2phi4="
+      "hash": "sha256-bpw3CYspOSCu0ov7UaskDibSO/3Zu/7LOtQorBZlSbw="
     }
   },
   "nodeModulesHashes": {
-    "aarch64-darwin": "sha256-cMY9sk0wiEP77jLvqg7dd6mKk5sfUtrQowAPQJQDUTA=",
-    "aarch64-linux": "sha256-WBVogHQ9VG32Fpn2tTrxQnSx1RBYJe93g5stEUV5ziw=",
-    "x86_64-linux": "sha256-lXuuA9NAw+UqTAkHfzSB6ng5iHrHqGsox1CVTZjFEU4="
+    "aarch64-darwin": "sha256-NrFnj+BuXtdQN13HdRLM5BRYcOsGMJIBaBkkChZ+Hyg=",
+    "aarch64-linux": "sha256-ZHFgUaw1q2dBKApNfmZRyeDoEEM5Uw3mnwVkrvPD3X8=",
+    "x86_64-linux": "sha256-PncRz9AfubyfDkvJUaMYb39ceMftHc5xipG8yqqUukU="
   },
   "downloads": [
     {
@@ -48,8 +48,8 @@
     },
     {
       "name": "brotli",
-      "url": "https://github.com/google/brotli/archive/028fb5a23661f123017c060daa546b55cf4bde29.tar.gz",
-      "hash": "sha256-Cv4JpTyLrZhhyN0fwShDCNVPGdKXm6NUHP3MmwX+Ng8="
+      "url": "https://github.com/google/brotli/archive/db24a98aed38a16de78cc05ca15cdd8dc2a0d92d.tar.gz",
+      "hash": "sha256-ETuWhd/BTdLzNg0HcoMmbuwvvfsP4+VgDxG+FR2g1o4="
     },
     {
       "name": "libdeflate",
@@ -138,9 +138,9 @@
     }
   ],
   "webkit": {
-    "rev": "0c06faadf65bf8e8c8ad3a5a8aca83e1e9ed653f",
-    "version": "0-unstable-2026-10-06",
-    "hash": "sha256-K+V3yJTPuUAS8EIXF5NO1kvSMkgr1e5kz9pWrww1I0Q=",
+    "rev": "d6375c72affe0f70222cdcb45012b10f0bf3a9d5",
+    "version": "0-unstable-2026-10-21",
+    "hash": "sha256-4DYGZfawinUre+Wo/JgpiR1ipXwtxxnqqFD6gRv+YAI=",
     "sparseCheckout": [
       "Configurations",
       "Source/cmake",
diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
index 7a4f4c52999d..3136adb32bbb 100644
--- a/pkgs/by-name/bu/bun-unwrapped/webkit.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
@@ -107,6 +107,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CMAKE_DISABLE_PRECOMPILE_HEADERS" true)
   ]
   ++ lib.optionals isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" llvmPackages.stdenv.hostPlatform.darwinMinVersion)
     (lib.cmakeFeature "CMAKE_OSX_SYSROOT" "")
     (lib.cmakeFeature "CMAKE_Swift_COMPILER" "${llvmPackages.stdenv.cc}/bin/clang")
     (lib.cmakeFeature "GPERF_EXECUTABLE" (lib.getExe gperf))
