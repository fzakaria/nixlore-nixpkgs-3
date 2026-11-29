From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vips: enable __structuredAttrs, migrate to versionCheckHook
Date: Sun, 29 Nov 2026 16:23:42 +0000
Message-ID: <595108.patch.f3a3b2f9742e@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/f3a3b2f9742ef8e1c3d5f7f8c24eef5fcaf7107c
X-GitHub-Login: anthonyroussel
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
