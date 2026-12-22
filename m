From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-backgroundremoval: remove unused dependencies and flags, update homepage
Date: Tue, 22 Dec 2026 10:12:38 +0000
Message-ID: <605938.patch.fe741df79206@nixpkgs.nixlore.dev>
In-Reply-To: <605938@nixpkgs.nixlore.dev>
References: <605938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605938/commits/fe741df792062a6cb7e064f119994845026e1e30
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../plugins/obs-backgroundremoval/package.nix | 20 +++----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
index fdc4a58d8456..3985fe6d0696 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
@@ -4,12 +4,8 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  pkg-config,
   obs-studio,
-  onnxruntime,
-  opencv,
   qt6,
-  curl,
   nix-update-script,
 }:
 
@@ -21,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "occ-ai";
+    owner = "royshil";
     repo = "obs-backgroundremoval";
     tag = finalAttrs.version;
     hash = "sha256-Otx9vd++2n2wl0kjnPIGUAOGnzs7DWtkRG3MwWzpmiY=";
@@ -36,26 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    pkg-config
   ];
 
   buildInputs = [
     obs-studio
-    onnxruntime
-    opencv.cxxdev
     qt6.qtbase
-    curl
   ];
 
   dontWrapQtApps = true;
 
-  cmakeFlags = [
-    (lib.cmakeBool "USE_SYSTEM_ONNXRUNTIME" true)
-    (lib.cmakeBool "USE_SYSTEM_OPENCV" true)
-    (lib.cmakeBool "ENABLE_FRONTEND_API" false)
-    (lib.cmakeBool "ENABLE_QT" false)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # clang-scan-deps does not find libc++'s headers.
     (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
   ];
@@ -75,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "OBS plugin to replace the background in portrait images and video";
-    homepage = "https://github.com/occ-ai/obs-backgroundremoval";
+    homepage = "https://github.com/royshil/obs-backgroundremoval";
     maintainers = with lib.maintainers; [
       randomizedcoder
       zahrun
