From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] libgxps: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:45 +0000
Message-ID: <610238.patch.dbf7482e7600@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/dbf7482e7600ba1d3db0604782bb7ddd6f5c6831
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgxps/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libgxps/package.nix b/pkgs/by-name/li/libgxps/package.nix
index 6611bcd7086a..abca937c3f5b 100644
--- a/pkgs/by-name/li/libgxps/package.nix
+++ b/pkgs/by-name/li/libgxps/package.nix
@@ -16,7 +16,7 @@
   lcms2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libgxps";
   version = "0.3.2";
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libgxps/${lib.versions.majorMinor version}/libgxps-${version}.tar.xz";
+    url = "mirror://gnome/sources/libgxps/${lib.versions.majorMinor finalAttrs.version}/libgxps-${finalAttrs.version}.tar.xz";
     sha256 = "bSeGclajXM+baSU+sqiKMrrKO5fV9O9/guNmf6Q1JRw=";
   };
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libgxps";
       versionPolicy = "none";
     };
   };
@@ -64,8 +64,8 @@ stdenv.mkDerivation rec {
     description = "GObject based library for handling and rendering XPS documents";
     homepage = "https://gitlab.gnome.org/GNOME/libgxps";
     license = lib.licenses.lgpl21Plus;
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" version;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
   };
-}
+})
