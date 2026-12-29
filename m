From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nightjar: 8.1.6 -> 8.1.7
Date: Tue, 29 Dec 2026 03:14:21 +0000
Message-ID: <608790.patch.884870ccf578@nixpkgs.nixlore.dev>
In-Reply-To: <608790@nixpkgs.nixlore.dev>
References: <608790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608790/commits/884870ccf578aa9ffa5d26debe4ca5f00047f294
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/RamazanKara/nightjar/releases/tag/v8.1.7
Diff: https://github.com/RamazanKara/nightjar/compare/v8.1.6...v8.1.7
Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ni/nightjar/package.nix  | 6 +++---
 pkgs/by-name/ni/nightjar/pyrowave.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nightjar/package.nix b/pkgs/by-name/ni/nightjar/package.nix
index e1d787878ffd..4fb7f725ffb6 100644
--- a/pkgs/by-name/ni/nightjar/package.nix
+++ b/pkgs/by-name/ni/nightjar/package.nix
@@ -74,7 +74,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nightjar";
-  version = "8.1.6";
+  version = "8.1.7";
 
   __structuredAttrs = true;
 
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "RamazanKara";
     repo = "nightjar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E2x2DHkFoGcQefsMvT0HUxtup8E89b6uppZFun7udno=";
+    hash = "sha256-b33PA9Mz23y7aG5T2QPVkEb5MgZPjtko3AkwJO0ewAQ=";
     # patched SDL, can't use sdl3 from nixpkgs
     fetchSubmodules = true;
   };
@@ -130,7 +130,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ dlopenLibs;
 
-  cargoHash = "sha256-4y54+cPRTL7dME2Eqwrdre6Xk65rriuF6CBXcOhItl0=";
+  cargoHash = "sha256-/jvuEymnDXSYe9g1KZTjNynw/Jd1MtoDrOYZueg6j5M=";
 
   nativeCheckInputs = [
     util-linux
diff --git a/pkgs/by-name/ni/nightjar/pyrowave.nix b/pkgs/by-name/ni/nightjar/pyrowave.nix
index 1c1c3cd03a7c..443ed8557e35 100644
--- a/pkgs/by-name/ni/nightjar/pyrowave.nix
+++ b/pkgs/by-name/ni/nightjar/pyrowave.nix
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${vulkan-volk.src} Granite/third_party/volk
     ln -s ${vulkan-headers.src} Granite/third_party/khronos/vulkan-headers
 
-    for patch in ${nightjar-src}/app/src/main/jni/pyrowave-renderer/patches/*.patch; do
-      patch -p1 < $patch
+    for patch in $(sed -n 's/^patches=//p' ${nightjar-src}/protocol/desktop-media/pyrowave-sdk.pin | tr , '\n' | grep -v ^0002-); do
+      patch -p1 < ${nightjar-src}/app/src/main/jni/pyrowave-renderer/patches/$patch.patch
     done
   '';
 
