From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo: remove data-compressed nginx helper
Date: Fri, 18 Dec 2026 14:34:46 +0000
Message-ID: <604233.patch.aed197f8f5f6@nixpkgs.nixlore.dev>
In-Reply-To: <604233@nixpkgs.nixlore.dev>
References: <604233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604233/commits/aed197f8f5f6ccf6293b744d2d3556e33e831206
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in matrix.
---
 pkgs/by-name/fo/forgejo/generic.nix | 26 ++++----------------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index f3d62710bba5..e0be63cb08c4 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -10,10 +10,9 @@
 
 {
   bash,
-  brotli,
+  config,
   buildGoModule,
   coreutils,
-  forgejo,
   git,
   gzip,
   lib,
@@ -22,8 +21,6 @@
   nixosTests,
   openssh,
   sqliteSupport ? true,
-  lndir,
-  runCommand,
   stdenv,
   fetchFromCodeberg,
   fetchpatch,
@@ -200,24 +197,6 @@ buildGoModule (finalAttrs: {
   );
 
   passthru = {
-    data-compressed =
-      runCommand "forgejo-data-compressed"
-        {
-          nativeBuildInputs = [
-            brotli
-            lndir
-          ];
-        }
-        ''
-          mkdir $out
-          lndir ${forgejo.data}/ $out/
-
-          # Create static gzip and brotli files
-          find -L $out -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' \
-            -exec gzip --best --keep --force {} ';' \
-            -exec brotli --best --keep --no-copy-stat {} ';'
-        '';
-
     tests = if lts then nixosTests.forgejo-lts else nixosTests.forgejo;
 
     updateScript = nix-update-script {
@@ -227,6 +206,9 @@ buildGoModule (finalAttrs: {
         "--subpackage=frontend"
       ];
     };
+  }
+  // lib.optionalAttrs config.allowAliases {
+    data-compressed = throw "'forgejo.data-compressed' has been removed"; # Added 2026-12-18
   };
 
   meta = {
