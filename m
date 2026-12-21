From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] tinyscheme: modernize
Date: Mon, 21 Dec 2026 08:32:58 +0000
Message-ID: <605385.patch.29dff08c0dbc@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/29dff08c0dbc4a6f954cc252ee35ece87c0f8cc4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ti/tinyscheme/package.nix | 28 ++++++++++++++++----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ti/tinyscheme/package.nix b/pkgs/by-name/ti/tinyscheme/package.nix
index f8404904fca0..d8f1038eff32 100644
--- a/pkgs/by-name/ti/tinyscheme/package.nix
+++ b/pkgs/by-name/ti/tinyscheme/package.nix
@@ -4,16 +4,18 @@
   fetchurl,
   dos2unix,
   runCommand,
-  tinyscheme,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tinyscheme";
   version = "1.42";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "mirror://sourceforge/tinyscheme/${pname}-${version}.tar.gz";
-    sha256 = "sha256-F7Cxv/0i89SdWDPiKhILM5A50s/aC0bW/FHdLwG0B60=";
+    url = "mirror://sourceforge/tinyscheme/tinyscheme-${finalAttrs.version}.tar.gz";
+    hash = "sha256-F7Cxv/0i89SdWDPiKhILM5A50s/aC0bW/FHdLwG0B60=";
   };
 
   nativeBuildInputs = [ dos2unix ];
@@ -40,20 +42,24 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/lib
     cp init.scm $out/lib
     cp libtinyscheme* $out/lib
     cp scheme $out/bin/tinyscheme
+
+    runHook postInstall
   '';
 
   passthru.tests = {
     # Checks that the program can run and exit:
-    simple = runCommand "${pname}-simple-test" { } ''
-      ${tinyscheme}/bin/tinyscheme <<<"(quit 0)"
+    simple = runCommand "${finalAttrs.pname}-simple-test" { } ''
+      ${finalAttrs.finalPackage}/bin/tinyscheme <<<"(quit 0)"
       echo "success" > $out
     '';
-    fileIo = runCommand "${pname}-file-io-test" { } ''
-      ${tinyscheme}/bin/tinyscheme <<EOF
+    fileIo = runCommand "${finalAttrs.pname}-file-io-test" { } ''
+      ${finalAttrs.finalPackage}/bin/tinyscheme <<EOF
         (call-with-output-file "$out"
           (lambda (p)
             (begin
@@ -62,8 +68,8 @@ stdenv.mkDerivation rec {
             )))
       EOF
     '';
-    helpText = runCommand "${pname}-help-text-test" { } ''
-      ${tinyscheme}/bin/tinyscheme '-?' | tee > $out || :
+    helpText = runCommand "${finalAttrs.pname}-help-text-test" { } ''
+      ${finalAttrs.finalPackage}/bin/tinyscheme '-?' | tee > $out || :
       [[ "$(cat $out)" =~ ^Usage: ]]
     '';
   };
@@ -80,4 +86,4 @@ stdenv.mkDerivation rec {
     mainProgram = "tinyscheme";
     platforms = lib.platforms.unix;
   };
-}
+})
