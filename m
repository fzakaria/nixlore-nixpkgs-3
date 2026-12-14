From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyrus_sasl: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 22:48:50 +0000
Message-ID: <602532.patch.2bb39adbb1ad@nixpkgs.nixlore.dev>
In-Reply-To: <602532@nixpkgs.nixlore.dev>
References: <602532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602532/commits/2bb39adbb1ad9ac13218dfe6c3e20241eda19263
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyrus_sasl/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
index b615a4ecdde3..4d7c01ce519a 100644
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ b/pkgs/by-name/cy/cyrus_sasl/package.nix
@@ -18,19 +18,20 @@
   buildPackages,
   pruneLibtoolFiles,
   nixosTests,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cyrus-sasl";
   version = "2.1.28";
 
   src = fetchurl {
     urls = [
-      "https://github.com/cyrusimap/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz"
-      "http://www.cyrusimap.org/releases/${pname}-${version}.tar.gz"
-      "http://www.cyrusimap.org/releases/old/${pname}-${version}.tar.gz"
+      "https://github.com/cyrusimap/cyrus-sasl/releases/download/cyrus-sasl-${finalAttrs.version}/cyrus-sasl-${finalAttrs.version}.tar.gz"
+      "http://www.cyrusimap.org/releases/cyrus-sasl-${finalAttrs.version}.tar.gz"
+      "http://www.cyrusimap.org/releases/old/cyrus-sasl-${finalAttrs.version}.tar.gz"
     ];
-    sha256 = "sha256-fM/Gq9Ae1nwaCSSzU+Um8bdmsh9C1FYu5jWo6/xbs4w=";
+    hash = "sha256-fM/Gq9Ae1nwaCSSzU+Um8bdmsh9C1FYu5jWo6/xbs4w=";
   };
 
   patches = [
@@ -73,6 +74,8 @@ stdenv.mkDerivation rec {
   ++ lib.optional enableMySQL libmysqlclient
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform pam) pam;
 
+  strictDeps = true;
+
   configureFlags = [
     "--with-openssl=${openssl.dev}"
     "--with-plugindir=${placeholder "out"}/lib/sasl2"
@@ -106,12 +109,16 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     inherit (nixosTests) parsedmarc postfix;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.cyrusimap.org/sasl";
     description = "Library for adding authentication support to connection-based protocols";
     platforms = lib.platforms.unix;
     license = lib.licenses.bsdOriginal;
+    pkgConfigModules = [ "libsasl2" ];
   };
-}
+})
