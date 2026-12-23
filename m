From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redland: update all callers to librdf_redland
Date: Wed, 23 Dec 2026 12:15:03 +0000
Message-ID: <606384.patch.4e73464c9fd4@nixpkgs.nixlore.dev>
In-Reply-To: <606384@nixpkgs.nixlore.dev>
References: <606384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384/commits/4e73464c9fd45f25116be90bca6badc5ba9cc117
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redstore/package.nix                      | 4 ++--
 pkgs/by-name/so/sonic-visualiser/package.nix              | 4 ++--
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 pkgs/development/r-modules/default.nix                    | 4 ++--
 pkgs/top-level/all-packages.nix                           | 2 --
 5 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/redstore/package.nix b/pkgs/by-name/re/redstore/package.nix
index 9c13bdb08988..d00662c708dc 100644
--- a/pkgs/by-name/re/redstore/package.nix
+++ b/pkgs/by-name/re/redstore/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  redland,
+  librdf_redland,
   pkg-config,
   gmp,
   zlib,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     gmp
-    redland
+    librdf_redland
     zlib
     librdf_raptor2
     librdf_rasqal
diff --git a/pkgs/by-name/so/sonic-visualiser/package.nix b/pkgs/by-name/so/sonic-visualiser/package.nix
index ec072d2e73ca..e9df2512b874 100644
--- a/pkgs/by-name/so/sonic-visualiser/package.nix
+++ b/pkgs/by-name/so/sonic-visualiser/package.nix
@@ -14,7 +14,7 @@
   libsndfile,
   pkg-config,
   libpulseaudio,
-  redland,
+  librdf_redland,
   rubberband,
   serd,
   sord,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     opusfile
     qt6.qtbase
     qt6.qtsvg
-    redland
+    librdf_redland
     rubberband
     serd
     sord
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 44edb246eeb5..551e118c4d2d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2513,6 +2513,13 @@ with haskellLib;
     ];
   }) super.reanimate;
 
+  # alias redland here after removing alias from all-packages.nix:
+  redland = pkgs.lib.dontDistribute (
+    super.redland.override {
+      redland = pkgs.librdf_redland;
+    }
+  );
+
   # Too strict bound on network (<3.2)
   hookup =
     appendPatches
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7427eb8b527e..65f592449404 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3226,8 +3226,8 @@ let
 
     redland = old.redland.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.redland}/include -I${pkgs.librdf_raptor2}/include/raptor2 -I${pkgs.librdf_rasqal}/include/rasqal";
-        PKGCONFIG_LIBS = "-L${pkgs.redland}/lib -L${pkgs.librdf_raptor2}/lib -L${pkgs.librdf_rasqal}/lib -lrdf -lraptor2 -lrasqal";
+        PKGCONFIG_CFLAGS = "-I${pkgs.librdf_redland}/include -I${pkgs.librdf_raptor2}/include/raptor2 -I${pkgs.librdf_rasqal}/include/rasqal";
+        PKGCONFIG_LIBS = "-L${pkgs.librdf_redland}/lib -L${pkgs.librdf_raptor2}/lib -L${pkgs.librdf_rasqal}/lib -lrdf -lraptor2 -lrasqal";
       };
     });
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7aed8e3c32c..c98646cf07e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5926,8 +5926,6 @@ with pkgs;
     haskellLib = haskell.lib.compose;
   };
 
-  redland = librdf_redland; # added 2018-04-25
-
   qadwaitadecorations-qt6 = callPackage ../by-name/qa/qadwaitadecorations/package.nix {
     useQt6 = true;
   };
