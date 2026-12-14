From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aprutils: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 22:10:16 +0000
Message-ID: <602513.patch.139f8a4a2834@nixpkgs.nixlore.dev>
In-Reply-To: <602513@nixpkgs.nixlore.dev>
References: <602513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602513/commits/139f8a4a2834c77c71c6ceb29b43ce2849cbf62b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aprutil/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index 176737717b5f..28146df6186b 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -16,6 +16,7 @@
   libxcrypt,
   cyrus_sasl,
   autoreconfHook,
+  testers,
 }:
 
 assert sslSupport -> openssl != null;
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://apache/apr/apr-util-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-lt4d1vagR20tLnlkkm2MHdw7sOIQ4bGBLTulpFSjkuI=";
+    hash = "sha256-lt4d1vagR20tLnlkkm2MHdw7sOIQ4bGBLTulpFSjkuI=";
   };
 
   patches = [
@@ -49,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--with-apr=${apr.dev}"
     "--with-expat=${expat.dev}"
@@ -75,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Always replacing the link flag with a generic link flag seems to help though, so let's do that for now.
     lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
       substituteInPlace Makefile \
-        --replace "-ldb-6.9" "-ldb"
+        --replace-fail "-ldb-6.9" "-ldb"
       substituteInPlace apu-1-config \
-        --replace "-ldb-6.9" "-ldb"
+        --replace-fail "-ldb-6.9" "-ldb"
     '';
 
   propagatedBuildInputs = [
@@ -94,9 +97,9 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     for f in $out/lib/*.la $out/lib/apr-util-1/*.la $dev/bin/apu-1-config; do
       substituteInPlace $f \
-        --replace "${expat.dev}/lib" "${expat.out}/lib" \
-        --replace "${db.dev}/lib" "${db.out}/lib" \
-        --replace "${openssl.dev}/lib" "${lib.getLib openssl}/lib"
+        --replace-fail "${expat.dev}/lib" "${expat.out}/lib" \
+        --replace-fail "${db.dev}/lib" "${db.out}/lib" \
+        --replace-fail "${openssl.dev}/lib" "${lib.getLib openssl}/lib"
     done
 
     # Give apr1 access to sed for runtime invocations.
@@ -107,8 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit sslSupport bdbSupport ldapSupport;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://apr.apache.org/";
     description = "Companion library to APR, the Apache Portable Runtime";
@@ -116,5 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
+    pkgConfigModules = [ "apr-util-1" ];
   };
 })
