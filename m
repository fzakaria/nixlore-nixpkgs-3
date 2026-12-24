From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] docbook-xsl-ns: convert hashes to SRI and remove suffix indirection
Date: Thu, 24 Dec 2026 15:35:56 +0000
Message-ID: <606956.patch.050c0cf03f58@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956/commits/050c0cf03f58ad0943d4f2f628675b8dbc64328d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Convert legacy base32 `sha256` hashes to SRI `hash` format.
- Inline the `docbook-xsl-ns` naming directly, removing leftover `suffix` / `legacySuffix` and `${finalAttrs.pname}` variable indirections.
---
 pkgs/by-name/do/docbook-xsl-ns/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-ns/package.nix b/pkgs/by-name/do/docbook-xsl-ns/package.nix
index cbb8d23e18a8..d5beccea6ec0 100644
--- a/pkgs/by-name/do/docbook-xsl-ns/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-ns/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.79.2";
 
   src = fetchurl {
-    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release/${finalAttrs.version}/docbook-xsl${suffix}-${finalAttrs.version}.tar.bz2";
-    sha256 = "0wd33z41kdsybyx3ay21w6bdlmgpd9kyn3mr5y520lsf8km28r9i";
+    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release/${finalAttrs.version}/docbook-xsl-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-MWUk6kROUyCKL7kO62dq91XaluFBeDW6X163Gcgfo3E=";
   };
 
   patches = [
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/docbook/xslt10-stylesheets/pull/37
     (fetchpatch {
       url = "https://src.fedoraproject.org/rpms/docbook-style-xsl/raw/e3ae7a97ed1d185594dd35954e1a02196afb205a/f/docbook-style-xsl-non-recursive-string-subst.patch";
-      sha256 = "0lrjjg5kpwwmbhkxzz6i5zmimb6lsvrrdhzc2qgjmb3r6jnsmii3";
+      hash = "sha256-I8aqrTR5rCofFuzDlvPW1Kwa6y/R/N8nXJXzO8uTMlM=";
       stripLen = "1";
     })
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://sourceforge.net/p/docbook/bugs/1385/
     (fetchpatch {
       url = "https://github.com/docbook/xslt10-stylesheets/commit/07631601e6602bc49b8eac3aab9d2b35968d3e7a.patch";
-      sha256 = "0igfhcr6hzcydqsnjsd181h5yl3drjnrwdmxcybr236m8255vkq3";
+      hash = "sha256-A89dikDVDJGXZ702nq3MbVBfYEChaWk1bp59aDKD7kU=";
       stripLen = "1";
     })
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
 
   installPhase = ''
-    dst=$out/share/xml/${finalAttrs.pname}
+    dst=$out/share/xml/docbook-xsl-ns
     mkdir -p $dst
     rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
     mv * $dst/
@@ -71,12 +71,12 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $dst $out/xml/xsl/docbook
 
     # More backwards compatibility
-    ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
+    ln -s $dst $out/share/xml/docbook-xsl-ns
   '';
 
   passthru.dbtoepub = writeScriptBin "dbtoepub" ''
     #!${bash}/bin/bash
-    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
+    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/docbook-xsl-ns/epub/bin/dbtoepub "$@"
   '';
 
   __structuredAttrs = true;
