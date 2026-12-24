From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] docbook-xsl-nons: convert hashes to SRI and remove suffix indirection
Date: Thu, 24 Dec 2026 15:35:55 +0000
Message-ID: <606956.patch.8822ef82007d@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956/commits/8822ef82007d64715b13de307c51064e1929d00b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Convert legacy base32 `sha256` hashes to SRI `hash` format.
- Inline the `docbook-xsl-nons` and `docbook-xsl` naming directly, removing leftover `suffix` / `legacySuffix` and `${finalAttrs.pname}` variable indirections.
---
 pkgs/by-name/do/docbook-xsl-nons/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-nons/package.nix b/pkgs/by-name/do/docbook-xsl-nons/package.nix
index 6945a996328f..43d01888f70f 100644
--- a/pkgs/by-name/do/docbook-xsl-nons/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-nons/package.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.79.2";
 
   src = fetchurl {
-    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release/${finalAttrs.version}/docbook-xsl${suffix}-${finalAttrs.version}.tar.bz2";
-    sha256 = "00i1hdyxim8jymv2dz68ix3wbs5w6isxm8ijb03qk3vs1g59x2zf";
+    url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release/${finalAttrs.version}/docbook-xsl-nons-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-7oueygt6j4kHWDKi2nU0vOjFR4/I/CZ29RLV2H2DIQI=";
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
+    dst=$out/share/xml/docbook-xsl-nons
     mkdir -p $dst
     rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
     mv * $dst/
@@ -71,12 +71,12 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $dst $out/xml/xsl/docbook
 
     # More backwards compatibility
-    ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
+    ln -s $dst $out/share/xml/docbook-xsl
   '';
 
   passthru.dbtoepub = writeScriptBin "dbtoepub" ''
     #!${bash}/bin/bash
-    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
+    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/docbook-xsl-nons/epub/bin/dbtoepub "$@"
   '';
 
   __structuredAttrs = true;
