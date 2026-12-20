From: "Reylak" <elreylak@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xash3d-fwgs: 0-unstable-2026-04-03 -> 0-unstable 2026-12-19
Date: Sun, 20 Dec 2026 15:56:31 +0000
Message-ID: <605102.patch.e63368574739@nixpkgs.nixlore.dev>
In-Reply-To: <605102@nixpkgs.nixlore.dev>
References: <605102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605102/commits/e63368574739c4a85941b4e92bfd1327c16027ae
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xash3d-fwgs/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
index ec155f7d9c7d..efb1a5b9152a 100644
--- a/pkgs/by-name/xa/xash3d-fwgs/package.nix
+++ b/pkgs/by-name/xa/xash3d-fwgs/package.nix
@@ -18,7 +18,7 @@
   makeWrapper,
 
   # Options
-  buildSdk ? false,
+  buildSdk ? stdenv.buildPlatform.is64bit,
   buildServer ? false,
 }:
 let
@@ -26,20 +26,14 @@ let
 in
 stdenv.mkDerivation {
   pname = "xash3d-fwgs";
-  version = "0-unstable-2026-04-03";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "FWGS";
     repo = "xash3d-fwgs";
-    rev = "255c9bcaed1cf02bc4c22276c8e39d5cdbfc0fb5";
-    hash = "sha256-xYlGy/JG0LdQbdJ3zU5Eqbl7kVtabDuS6bfUi8C/Bug=";
-    postCheckout = ''
-      cd $out/3rdparty
-      git submodule update --init --recursive \
-        MultiEmulator extras/xash-extras gl-wes-v2 gl4es/gl4es \
-        libbacktrace/libbacktrace library_suffix maintui mainui nanogl \
-        vgui_support
-    '';
+    fetchSubmodules = true;
+    rev = "34ed1e23016aded606f7b9f3f0da0554f8861e47";
+    hash = "sha256-yF8l2g0s81cdcXVXZONnDU8hlYpVjGPybKcSXL54XZ0=";
   };
 
   nativeBuildInputs = [
@@ -96,7 +90,10 @@ stdenv.mkDerivation {
     description = "Xash3D FWGS engine";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ r4v3n6101 ];
+    maintainers = with lib.maintainers; [
+      r4v3n6101
+      reylak
+    ];
     mainProgram = exe;
   };
 }
