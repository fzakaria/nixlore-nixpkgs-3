From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] totem-pl-parser: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:51 +0000
Message-ID: <610238.patch.58bcda081fbc@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/58bcda081fbc9b4beee0e29eb2275c3b2431e923
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/totem-pl-parser/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/totem-pl-parser/package.nix b/pkgs/by-name/to/totem-pl-parser/package.nix
index beec96d34af0..6971271fd623 100644
--- a/pkgs/by-name/to/totem-pl-parser/package.nix
+++ b/pkgs/by-name/to/totem-pl-parser/package.nix
@@ -13,12 +13,12 @@
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "totem-pl-parser";
   version = "3.26.7";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/totem-pl-parser/${lib.versions.majorMinor version}/totem-pl-parser-${version}.tar.xz";
+    url = "mirror://gnome/sources/totem-pl-parser/${lib.versions.majorMinor finalAttrs.version}/totem-pl-parser-${finalAttrs.version}.tar.xz";
     sha256 = "YNUXwayr5UrjN/ZEUSZPx2cwaW6q4mtUgPs3FmaJtfM=";
   };
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "totem-pl-parser";
       versionPolicy = "odd-unstable";
     };
   };
@@ -63,4 +63,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.unix;
   };
-}
+})
