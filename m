From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gopher64: 1.2.2 -> 1.2.6
Date: Thu, 24 Dec 2026 14:59:33 +0000
Message-ID: <606946.patch.9c00a9b3736e@nixpkgs.nixlore.dev>
In-Reply-To: <606946@nixpkgs.nixlore.dev>
References: <606946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606946/commits/9c00a9b3736e4a1207510992401b81c41ba684c5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/go/gopher64/package.nix          | 11 +++---
 .../go/gopher64/use-sdl3-via-pkg-config.patch | 36 ++++++-------------
 2 files changed, 15 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index 0bc569251261..f97f6f02d0ca 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -10,9 +10,9 @@
   pkg-config,
 
   # buildInputs
+  aws-lc,
   fontconfig,
   moltenvk,
-  openssl,
   sdl3,
   sdl3-ttf,
   vulkan-loader,
@@ -23,7 +23,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gopher64";
-  version = "1.2.2";
+  version = "1.2.6";
 
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "gopher64";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-+swQAyhYpwIXxjRML2QEX+hwE8yN3b+91/xV2oJ9LOU=";
+    hash = "sha256-kmDygukcMvwtjTmd6hC+hHASJ0rnagzl+6IMFjGzMH8=";
   };
 
   cargoPatches = [
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./no-homebrew.patch
   ];
 
-  cargoHash = "sha256-rFpXgvh5xdqXM1D/E2G0d2OOZeGSp+oj7rvaj0u+Lck=";
+  cargoHash = "sha256-8lZYWUlwbmcT1vovE2+duEagmMVVfp9bOo6WAjrxRGg=";
 
   # don't use lld on aarch64-linux
   postPatch = ''
@@ -54,7 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   env = {
-    OPENSSL_NO_VENDOR = "1";
     ZSTD_SYS_USE_PKG_CONFIG = true;
     GIT_DESCRIBE = finalAttrs.version;
   };
@@ -69,8 +68,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     fontconfig
-    openssl
     sdl3
     sdl3-ttf
     zstd
diff --git a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
index 88505cbe2e5d..42f89b7416ad 100644
--- a/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
+++ b/pkgs/by-name/go/gopher64/use-sdl3-via-pkg-config.patch
@@ -1,24 +1,8 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index 05e1104..e8310cf 100644
+index dcd2085..c4506ec 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -1149,15 +1149,6 @@ dependencies = [
-  "hashbrown 0.16.1",
- ]
- 
--[[package]]
--name = "cmake"
--version = "0.1.58"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c0f78a02292a74a88ac736019ab962ece0bc380e3f977bf72e376c5d78ff0678"
--dependencies = [
-- "cc",
--]
--
- [[package]]
- name = "cmov"
- version = "0.5.4"
-@@ -5372,12 +5363,6 @@ dependencies = [
+@@ -5396,12 +5396,6 @@ dependencies = [
   "memchr",
  ]
  
@@ -31,21 +15,21 @@ index 05e1104..e8310cf 100644
  [[package]]
  name = "rspolib"
  version = "0.1.2"
-@@ -5847,43 +5832,24 @@ dependencies = [
+@@ -5872,43 +5866,24 @@ dependencies = [
   "tiny-skia 0.11.4",
  ]
  
 -[[package]]
 -name = "sdl3-src"
--version = "3.4.20"
+-version = "3.4.22"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "dc5181b85760f18170dbc15b27b00d5aaaa003058bb14333ec7dd280665ef3a4"
+-checksum = "2cbd7913d7516da9b6b06701ef3b0b6f0aaba998d3ab8845c87cddd649ba30bd"
 -
  [[package]]
  name = "sdl3-sys"
- version = "0.7.3+SDL-3.4.20"
+ version = "0.7.4+SDL-3.4.22"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "0e68da4d2bcf29a81a1ea71ec27b93bb27151d649c2b186eb5988ad4dcb17d11"
+ checksum = "bc59faf6b7d40cad5afe0c52d75a5d0b32dd147fa1dede33dc938fa34c892aec"
  dependencies = [
 - "cc",
 - "cmake",
@@ -63,9 +47,9 @@ index 05e1104..e8310cf 100644
 -
  [[package]]
  name = "sdl3-ttf-sys"
- version = "0.7.1+SDL-ttf-3.2.2"
+ version = "0.7.2+SDL-ttf-3.2.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "d254e537d2d96b3e2d6e8a3dd4850a1361b8689c3d95c6c1dfdc02b091307eef"
+ checksum = "1af01a48820050da8beb1c38aa8b7f1dd4cd967d449a5d7a79a2b08a7392c312"
  dependencies = [
 - "cmake",
   "pkg-config",
@@ -76,7 +60,7 @@ index 05e1104..e8310cf 100644
  ]
  
 diff --git a/Cargo.toml b/Cargo.toml
-index e97fee1..ebbd8a3 100644
+index 715e836..19c55a8 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
 @@ -45,14 +45,14 @@ slint = { version = "1.16", default-features = false, features = ["compat-1-2",
