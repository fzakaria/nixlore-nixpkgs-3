From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 23:55:23 +0000
Message-ID: <602570.patch.35008a4c04ce@nixpkgs.nixlore.dev>
In-Reply-To: <602570@nixpkgs.nixlore.dev>
References: <602570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602570/commits/35008a4c04ce274505128d332bffcdc92bf15aa9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openldap/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index 0b005cc40383..fe92470438eb 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -18,6 +18,7 @@
 
   # passthru
   nixosTests,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,14 +71,16 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
   ];
 
+  strictDeps = true;
+
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
     MACOSX_DEPLOYMENT_TARGET=10.16
   '';
 
   configureFlags = [
-    "--enable-crypt"
-    "--enable-overlays"
-    "--enable-spasswd"
+    (lib.enableFeature true "crypt")
+    (lib.enableFeature true "overlays")
+    (lib.enableFeature true "spasswd")
     (lib.enableFeature withModules "argon2")
     (lib.enableFeature withModules "modules")
   ]
@@ -160,8 +163,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     inherit (nixosTests) openldap;
     kerberosWithLdap = nixosTests.kerberos.ldap;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.openldap.org/";
     description = "Open source implementation of the Lightweight Directory Access Protocol";
@@ -171,5 +177,9 @@ stdenv.mkDerivation (finalAttrs: {
       helsinki-Jo
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "lber"
+      "ldap"
+    ];
   };
 })
