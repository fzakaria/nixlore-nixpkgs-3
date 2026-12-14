From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sratom: enable structuredAttrs, modernize
Date: Mon, 14 Dec 2026 22:29:04 +0000
Message-ID: <602519.patch.5d1070991c0e@nixpkgs.nixlore.dev>
In-Reply-To: <602519@nixpkgs.nixlore.dev>
References: <602519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602519/commits/5d1070991c0e42d1913560103d5825233b29940d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/sratom/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sr/sratom/package.nix b/pkgs/by-name/sr/sratom/package.nix
index 0956ec895321..29f32b4148db 100644
--- a/pkgs/by-name/sr/sratom/package.nix
+++ b/pkgs/by-name/sr/sratom/package.nix
@@ -9,9 +9,10 @@
   serd,
   sord,
   writeScript,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sratom";
   version = "0.6.22";
 
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.xz";
+    url = "https://download.drobilla.net/sratom-${finalAttrs.version}.tar.xz";
     hash = "sha256-Agm30PIslqu0FnIu1zWwkzvkeTHs/0qksm3td2C08lI=";
   };
 
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
   '';
 
   mesonFlags = [
-    "-Ddocs=disabled"
+    (lib.mesonEnable "docs" false)
   ];
 
   passthru = {
@@ -58,15 +59,19 @@ stdenv.mkDerivation rec {
       new_version="$(curl -s https://drobilla.net/category/sratom/ |
           pcre2grep -o1 'download.drobilla.net/sratom-([0-9.]+).tar.xz' |
           head -n1)"
-      update-source-version ${pname} "$new_version"
+      update-source-version sratom "$new_version"
     '';
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://drobilla.net/software/sratom";
     description = "Library for serialising LV2 atoms to/from RDF";
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "sratom-0" ];
   };
-}
+})
