From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo: remove data-compressed nginx helper
Date: Fri, 18 Dec 2026 14:34:46 +0000
Message-ID: <604233.patch.75f3099035c9@nixpkgs.nixlore.dev>
In-Reply-To: <604233@nixpkgs.nixlore.dev>
References: <604233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604233/commits/75f3099035c9e05ef67b4689ac37fb784e17575b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in matrix.
---
 pkgs/by-name/fo/forgejo/generic.nix | 26 ++++----------------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 63b3668565f3..7d9d508290a3 100644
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
@@ -226,6 +205,9 @@ buildGoModule (finalAttrs: {
         "v(${lib.versions.major finalAttrs.version}\\.[0-9.]+)"
       ];
     };
+  }
+  // lib.optionalAttrs config.allowAliases {
+    data-compressed = throw "'forgejo.data-compressed' has been removed"; # Added 2026-12-18
   };
 
   meta = {
