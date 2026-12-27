From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] docbook-xsl-*: leave no unpatched scripts executable
Date: Sun, 27 Dec 2026 00:45:53 +0000
Message-ID: <607833.patch.b2f2d578cfc8@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/b2f2d578cfc81106d5e44e223b47a8ed12225ed6
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stylesheets/xslt/docbook-xsl/default.nix  | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index bb6f957c8b3b..8bef7e18b0f5 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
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
 
@@ -84,11 +84,23 @@ let
           runHook postInstall
         '';
 
-        passthru.dbtoepub = writeScriptBin "dbtoepub" ''
-          #!${bash}/bin/bash
-          exec -a dbtoepub ${ruby}/bin/ruby ${self}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
+        preFixup = ''
+          # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
+          # Requires ruby, included in passthru instead
+          chmod a-x $out/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub
+          # Requires perl, included in passthru instead
+          chmod a-x $out/share/xml/${finalAttrs.pname}/fo/pdf2index
         '';
 
+        passthru = {
+          dbtoepub = writeShellScriptBin "dbtoepub" ''
+            exec -a dbtoepub ${lib.getExe ruby} ${self}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
+          '';
+          pdf2index = writeShellScriptBin "pdf2index" ''
+            exec -a pdf2index ${lib.getExe perl} ${self}/share/xml/${finalAttrs.pname}/fo/pdf2index "$@"
+          '';
+        };
+
         __structuredAttrs = true;
 
         meta = {
