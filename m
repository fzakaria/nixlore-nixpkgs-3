From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_cloudcompare:_2.13.2-unstable-2026-08-21_=E2=86=92_?= =?utf-8?q?2.14.0?=
Date: Fri, 18 Dec 2026 19:58:22 +0000
Message-ID: <604375.patch.39921b3f1724@nixpkgs.nixlore.dev>
In-Reply-To: <604375@nixpkgs.nixlore.dev>
References: <604375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604375/commits/39921b3f1724966f93bcec44925cdbeb59c7c972
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudcompare/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
index 49765a469ade..487db7234ad2 100644
--- a/pkgs/by-name/cl/cloudcompare/package.nix
+++ b/pkgs/by-name/cl/cloudcompare/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cloudcompare";
-  version = "2.13.2-unstable-2026-08-21";
+  version = "2.14.0";
 
   scriptDeps = true;
   __structuredAttrs = true;
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "CloudCompare";
     repo = "CloudCompare";
-    rev = "be1fdb0fd05ec42d6922d7f18b22aab71c168ad6";
-    hash = "sha256-dlB3d6AE8R5SjjVUHvYv3D4FjlOnEHHLoDexejwUp6U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v3wEIkChGSIu9FZbqxob5hXXaL/pJBB4xwoK5+E5vqo=";
     fetchSubmodules = true;
   };
 
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPLUGIN_IO_QE57=ON"
     "-DPLUGIN_IO_QFBX=OFF" # Autodesk FBX SDK is gratis+proprietary; not packaged in nixpkgs
     "-DPLUGIN_IO_QLAS=ON" # required for .las/.laz support
-    "-DLASZIP_INCLUDE_DIR=${lib.getInclude laszip}/include/laszip"
     "-DPLUGIN_IO_QPHOTOSCAN=ON"
     "-DPLUGIN_IO_QRDB=OFF" # Riegl rdblib is proprietary; not packaged in nixpkgs
 
