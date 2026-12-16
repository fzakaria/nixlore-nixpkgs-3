From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libheif: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 10:30:48 +0000
Message-ID: <603139.patch.95b5c35d8691@nixpkgs.nixlore.dev>
In-Reply-To: <603139@nixpkgs.nixlore.dev>
References: <603139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603139/commits/95b5c35d8691c516c338a487d9a8337ecd50ee47
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libheif/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index 89222dcb3e7b..ad716758526f 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -20,6 +20,7 @@
   imv,
   python3Packages,
   vips,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "strukturag";
     repo = "libheif";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cC7a+xeEbWTw748+gYzpj0H9MGGgExXUndZrpFMoH40=";
   };
 
@@ -57,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
   ];
 
+  strictDeps = true;
+
   # Fix installation path for gdk-pixbuf module
   env.PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${placeholder "lib"}/${gdk-pixbuf.moduleDir}";
 
@@ -81,13 +84,23 @@ stdenv.mkDerivation (finalAttrs: {
       vips
       ;
     inherit (python3Packages) pillow-heif;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://www.libheif.org/";
     description = "ISO/IEC 23008-12:2017 HEIF image file format decoder and encoder";
     license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ kuflierl ];
+    pkgConfigModules = [ "libheif" ];
+    cmakeConfigModules = [ "libheif" ];
   };
 })
