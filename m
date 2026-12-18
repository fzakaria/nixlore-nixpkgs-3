From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo: remove data-compressed nginx helper
Date: Fri, 18 Dec 2026 14:34:46 +0000
Message-ID: <604233.patch.11eedb3c0b4f@nixpkgs.nixlore.dev>
In-Reply-To: <604233@nixpkgs.nixlore.dev>
References: <604233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604233/commits/11eedb3c0b4fcf87ad83b54ae650216d72a009f6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 26 ++++----------------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 5274d1796c7b..6c6f306d94c9 100644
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
+    data-compressed = throw "'forgejo.data-compressed' has been removed. An alternative is 'pkgs.compressDrvWeb config.services.forgejo.package.data {}'"; # Added 2026-12-18
   };
 
   meta = {
