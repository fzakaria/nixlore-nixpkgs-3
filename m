From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redland: migrate alias to aliases.nix and update callers
Date: Wed, 23 Dec 2026 12:15:03 +0000
Message-ID: <606384.patch.504185f6c66a@nixpkgs.nixlore.dev>
In-Reply-To: <606384@nixpkgs.nixlore.dev>
References: <606384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384/commits/504185f6c66afce7a8b9255a284f5c1b73f651e8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redstore/package.nix                      | 4 ++--
 pkgs/by-name/so/sonic-visualiser/package.nix              | 4 ++--
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 pkgs/development/r-modules/default.nix                    | 4 ++--
 pkgs/top-level/aliases.nix                                | 1 +
 pkgs/top-level/all-packages.nix                           | 2 --
 6 files changed, 12 insertions(+), 8 deletions(-)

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
index 681a8e1ab6f7..3414e8ed7992 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2498,6 +2498,11 @@ with haskellLib;
     ];
   }) super.reanimate;
 
+  # Override redland due to moving to aliases.nix
+  redland = super.redland.override {
+    redland = pkgs.librdf_redland;
+  };
+
   # Too strict bound on network (<3.2)
   hookup =
     appendPatches
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4824367296a8..a3b7abf2a9e9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3230,8 +3230,8 @@ let
 
     redland = old.redland.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.redland}/include -I${pkgs.librdf_raptor2}/include/raptor2 -I${pkgs.librdf_rasqal}/include/rasqal";
-        PKGCONFIG_LIBS = "-L${pkgs.redland}/lib -L${pkgs.librdf_raptor2}/lib -L${pkgs.librdf_rasqal}/lib -lrdf -lraptor2 -lrasqal";
+        PKGCONFIG_CFLAGS = "-I${pkgs.librdf_redland}/include -I${pkgs.librdf_raptor2}/include/raptor2 -I${pkgs.librdf_rasqal}/include/rasqal";
+        PKGCONFIG_LIBS = "-L${pkgs.librdf_redland}/lib -L${pkgs.librdf_raptor2}/lib -L${pkgs.librdf_rasqal}/lib -lrdf -lraptor2 -lrasqal";
       };
     });
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 69e9d78d1d2c..312ed1c3e9f7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2511,6 +2511,7 @@ mapAliases {
   recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
+  redland = librdf_redland; # Added 2018-04-25
   redoc-cli = throw "'redoc-cli' been removed because it has been marked as broken since at least November 2024. Consider using 'redocly' instead."; # Added 2025-10-01
   redocly-cli = throw "'redocly-cli' has been renamed to/replaced by 'redocly'"; # Converted to throw 2025-10-27
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d411e21bb869..fdb02b4b5bd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5928,8 +5928,6 @@ with pkgs;
     haskellLib = haskell.lib.compose;
   };
 
-  redland = librdf_redland; # added 2018-04-25
-
   qadwaitadecorations-qt6 = callPackage ../by-name/qa/qadwaitadecorations/package.nix {
     useQt6 = true;
   };
