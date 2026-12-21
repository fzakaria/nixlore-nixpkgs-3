From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/49] replace-secret: modernize
Date: Mon, 21 Dec 2026 09:32:07 +0000
Message-ID: <605404.patch.1040b96fec78@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/1040b96fec78843d962dc8adb2ea86471fea7946
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I8b3025f5dcf9357935f8738eb41286da6a6a6964
---
 pkgs/by-name/re/replace-secret/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/replace-secret/package.nix b/pkgs/by-name/re/replace-secret/package.nix
index ce2e608dd02f..7b042d5585fe 100644
--- a/pkgs/by-name/re/replace-secret/package.nix
+++ b/pkgs/by-name/re/replace-secret/package.nix
@@ -6,18 +6,27 @@
 
 stdenv.mkDerivation {
   name = "replace-secret";
-  buildInputs = [ python3 ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   dontUnpack = true;
+
+  buildInputs = [ python3 ];
+
   installPhase = ''
     runHook preInstall
+
     install -D ${./replace-secret.py} $out/bin/replace-secret
-    patchShebangs $out
+
     runHook postInstall
   '';
 
   doInstallCheck = true;
 
   installCheckPhase = ''
+    runHook preInstallCheck
+
     install -m 0600 ${./test/input_file} long_test
     $out/bin/replace-secret "replace this" ${./test/passwd} long_test
     $out/bin/replace-secret "and this" ${./test/rsa} long_test
@@ -27,6 +36,8 @@ stdenv.mkDerivation {
     $out/bin/replace-secret "replace this" <(echo "a") short_test
     $out/bin/replace-secret "and this" <(echo "b") short_test
     diff ${./test/expected_short_output} short_test
+
+    runHook postInstallCheck
   '';
   meta = {
     platforms = lib.platforms.all;
