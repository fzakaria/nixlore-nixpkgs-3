From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] libdmapsharing: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:41 +0000
Message-ID: <610238.patch.6b250c73ec31@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/6b250c73ec316bc1854e381a88e22eca8e2ad6fc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdmapsharing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdmapsharing/package.nix b/pkgs/by-name/li/libdmapsharing/package.nix
index 3d14d274086c..b0ee241817b8 100644
--- a/pkgs/by-name/li/libdmapsharing/package.nix
+++ b/pkgs/by-name/li/libdmapsharing/package.nix
@@ -19,7 +19,7 @@
   withGtkDoc ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libdmapsharing";
   version = "3.9.13";
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "libdmapsharing";
-    rev = "${lib.toUpper pname}_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    rev = "LIBDMAPSHARING_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-oR9lpOFxgGfrtzncFT6dbmhKQfcuH/NvhOR/USHAHQc=";
   };
 
@@ -93,4 +93,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
