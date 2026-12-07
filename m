From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/48] vips: enable __structuredAttrs, migrate to versionCheckHook
Date: Mon, 07 Dec 2026 12:51:27 +0000
Message-ID: <598753.patch.1a46f09d9756@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/1a46f09d9756bb311cb2b2b47184eb4ee41aa475
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also don't build the examples.
---
 pkgs/by-name/vi/vips/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 68d7d659b080..a13544de63d2 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -55,12 +55,15 @@
   testers,
   nix-update-script,
   imaginary,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
   version = "8.19.0";
 
+  __structuredAttrs = true;
+
   outputs = [
     "bin"
     "out"
@@ -142,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "pdfium" false)
     (lib.mesonEnable "nifti" false)
     (lib.mesonEnable "spng" false) # we want to use libpng
+    (lib.mesonBool "examples" false)
     (lib.mesonEnable "introspection" withIntrospection)
   ]
   ++ lib.optional withDevDoc (lib.mesonBool "docs" true)
@@ -151,15 +155,14 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
       };
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "vips --version";
-      };
       inherit imaginary;
     };
     updateScript = nix-update-script {
