From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages.Rhdf5lib: avoid vendored libraries
Date: Tue, 29 Dec 2026 21:11:26 +0000
Message-ID: <609123.patch.170cd2b375bf@nixpkgs.nixlore.dev>
In-Reply-To: <609123@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123/commits/170cd2b375bfa11ff95d6067d6a13f8d45406cee
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build system upstream was reworked and our previous patches are no
longer sufficient to avoid using the vendored libraries.
---
 pkgs/development/r-modules/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 65f592449404..375d5bda274a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -532,9 +532,6 @@ let
       pkg-config
     ];
     RcppZiggurat = [ pkgs.gsl ]; # for gsl-config
-    Rhdf5lib = with pkgs; [
-      cmake
-    ];
     Rhisat2 = [
       pkgs.which
       pkgs.hostname
@@ -1385,10 +1382,6 @@ let
       zlib
     ];
     Rglpk = [ pkgs.glpk ];
-    Rhdf5lib = with pkgs; [
-      curl
-      zlib
-    ];
     Rhpc = with pkgs; [
       # deps for `R CMD config --ldflags`
       bzip2
@@ -2588,6 +2581,14 @@ let
         ];
         patches = [ ./patches/Rhdf5lib.patch ];
         passthru.hdf5 = hdf5;
+        postPatch = ''
+          echo > tools/hdf5_setup.R
+          echo > tools/libaec_setup.R
+          substituteInPlace R/zzz.R \
+            --replace-fail \
+              'settings_file <- system.file("lib", "libhdf5.settings", package="Rhdf5lib", mustWork=TRUE)' \
+              'settings_file <- "${lib.getLib hdf5}/lib/libhdf5.settings"'
+        '';
       });
 
     Rhisat2 = old.Rhisat2.overrideAttrs (attrs: {
