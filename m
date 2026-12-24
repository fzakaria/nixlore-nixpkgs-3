From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] docbook-xsl: merge @SFrijters changes into split derivations
Date: Thu, 24 Dec 2026 15:35:59 +0000
Message-ID: <606956.patch.5e5ce52d10e1@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956/commits/5e5ce52d10e1b5638360caa1a37243845e552028
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook-xsl-nons/package.nix | 22 +++++++++++++++-----
 pkgs/by-name/do/docbook-xsl-ns/package.nix   | 22 +++++++++++++++-----
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-nons/package.nix b/pkgs/by-name/do/docbook-xsl-nons/package.nix
index 2eb013a77233..43f14a8ac567 100644
--- a/pkgs/by-name/do/docbook-xsl-nons/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-nons/package.nix
@@ -5,9 +5,9 @@
   fetchurl,
   fetchpatch,
   findXMLCatalogs,
-  writeScriptBin,
+  writeShellScriptBin,
   ruby,
-  bash,
+  perl,
   withManOptDedupPatch ? false,
 }:
 
@@ -69,11 +69,23 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $dst $out/share/xml/docbook-xsl
   '';
 
-  passthru.dbtoepub = writeScriptBin "dbtoepub" ''
-    #!${bash}/bin/bash
-    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/docbook-xsl-nons/epub/bin/dbtoepub "$@"
+  preFixup = ''
+    # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
+    # Requires ruby, included in passthru instead
+    chmod a-x $out/share/xml/docbook-xsl-nons/epub/bin/dbtoepub
+    # Requires perl, included in passthru instead
+    chmod a-x $out/share/xml/docbook-xsl-nons/fo/pdf2index
   '';
 
+  passthru = {
+    dbtoepub = writeShellScriptBin "dbtoepub" ''
+      exec -a dbtoepub ${lib.getExe ruby} ${finalAttrs.finalPackage}/share/xml/docbook-xsl-nons/epub/bin/dbtoepub "$@"
+    '';
+    pdf2index = writeShellScriptBin "pdf2index" ''
+      exec -a pdf2index ${lib.getExe perl} ${finalAttrs.finalPackage}/share/xml/docbook-xsl-nons/fo/pdf2index "$@"
+    '';
+  };
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/by-name/do/docbook-xsl-ns/package.nix b/pkgs/by-name/do/docbook-xsl-ns/package.nix
index a6323f6ac490..029bce1cf2e0 100644
--- a/pkgs/by-name/do/docbook-xsl-ns/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-ns/package.nix
@@ -5,9 +5,9 @@
   fetchurl,
   fetchpatch,
   findXMLCatalogs,
-  writeScriptBin,
+  writeShellScriptBin,
   ruby,
-  bash,
+  perl,
   withManOptDedupPatch ? false,
 }:
 
@@ -69,11 +69,23 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $dst $out/share/xml/docbook-xsl-ns
   '';
 
-  passthru.dbtoepub = writeScriptBin "dbtoepub" ''
-    #!${bash}/bin/bash
-    exec -a dbtoepub ${ruby}/bin/ruby ${finalAttrs.finalPackage}/share/xml/docbook-xsl-ns/epub/bin/dbtoepub "$@"
+  preFixup = ''
+    # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
+    # Requires ruby, included in passthru instead
+    chmod a-x $out/share/xml/docbook-xsl-ns/epub/bin/dbtoepub
+    # Requires perl, included in passthru instead
+    chmod a-x $out/share/xml/docbook-xsl-ns/fo/pdf2index
   '';
 
+  passthru = {
+    dbtoepub = writeShellScriptBin "dbtoepub" ''
+      exec -a dbtoepub ${lib.getExe ruby} ${finalAttrs.finalPackage}/share/xml/docbook-xsl-ns/epub/bin/dbtoepub "$@"
+    '';
+    pdf2index = writeShellScriptBin "pdf2index" ''
+      exec -a pdf2index ${lib.getExe perl} ${finalAttrs.finalPackage}/share/xml/docbook-xsl-ns/fo/pdf2index "$@"
+    '';
+  };
+
   __structuredAttrs = true;
 
   meta = {
