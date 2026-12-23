From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redland: migrate alias to aliases.nix and update callers
Date: Wed, 23 Dec 2026 12:15:03 +0000
Message-ID: <606384.patch.7ebb1715cb12@nixpkgs.nixlore.dev>
In-Reply-To: <606384@nixpkgs.nixlore.dev>
References: <606384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384/commits/7ebb1715cb12c2f3dcdcd3e0f0a65d63b38a043f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223121503.Xb-Zkb-x3YrgCEWX1qXgsAdmuPgKRtyxDoD-yGuVW50@z>

---
 pkgs/by-name/re/redstore/package.nix                      | 4 ++--
 pkgs/by-name/so/sonic-visualiser/package.nix              | 4 ++--
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 pkgs/development/r-modules/default.nix                    | 4 ++--
 pkgs/top-level/aliases.nix                                | 3 +++
 pkgs/top-level/all-packages.nix                           | 2 --
 6 files changed, 14 insertions(+), 8 deletions(-)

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
index 44edb246eeb5..a414cd484cc7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2513,6 +2513,11 @@ with haskellLib;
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
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8085559ba629..86070db30ab6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2504,7 +2504,9 @@ mapAliases {
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
   rapidsvn = throw "'rapidsvn' has been removed because upstream archived the project after development stopped in August 2021"; # Added 2026-09-02
+  raptor2 = librdf_raptor2; # Added 2026-12-24
   rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
+  rasqal = librdf_rasqal; # Added 2026-12-24
   rates = throw "'rates' has been removed as it was broken and unmaintained upstream"; # Added 2026-08-24
   raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
   rdesktop = throw "'rdesktop' has been removed due to a lack of maintenance upstream"; # Added 2026-11-22
@@ -2514,6 +2516,7 @@ mapAliases {
   recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
+  redland = librdf_redland; # Added 2026-12-24
   redoc-cli = throw "'redoc-cli' been removed because it has been marked as broken since at least November 2024. Consider using 'redocly' instead."; # Added 2025-10-01
   redocly-cli = throw "'redocly-cli' has been renamed to/replaced by 'redocly'"; # Converted to throw 2025-10-27
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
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
