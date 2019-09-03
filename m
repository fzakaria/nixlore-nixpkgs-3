From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/81] nix-doc-tools: add docs-format
Date: Tue, 03 Sep 2019 17:42:42 +0000
Message-ID: <68020.patch.30f5c29a338c@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/30f5c29a338ca21b2f5e9c05253cfc1827b8ba72
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 14 ++++++++++++--
 pkgs/tools/misc/nix-doc-tools/lib.nix     |  4 ++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 1732d5ea299d..5c9a6eb7afd5 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -64,7 +64,17 @@ let
        echo "Not OK. Try «docs-debug» if you need help."
        exit 1
      fi
-  '';
+   '';
+
+   tools.format = writeShellScriptBin "docs-format" ''
+    PATH=${lib.makeBinPath (doclib.toolbox.dev)}
+
+    set -eux
+
+	  find ${toString src} '*.xml' -type f -print0  \
+      | xargs -0 -I{} -n1 \
+        xmlformat --config-file '${./xmlformat.conf}' -i {}
+   '';
 
   tools.debug = writeShellScriptBin "docs-debug" ''
     PATH=${lib.makeBinPath (doclib.toolbox.dev)}
@@ -146,7 +156,7 @@ in stdenvNoCC.mkDerivation {
   inherit name src;
 
   buildInputs = [ tools.build ] ++ (if nix-shell then [
-    tools.nix-shell-generate tools.validate tools.debug
+    tools.nix-shell-generate tools.validate tools.debug tools.format
   ] else [
     tools.generate
   ]) ;
diff --git a/pkgs/tools/misc/nix-doc-tools/lib.nix b/pkgs/tools/misc/nix-doc-tools/lib.nix
index c23ca4643459..130c9764883d 100644
--- a/pkgs/tools/misc/nix-doc-tools/lib.nix
+++ b/pkgs/tools/misc/nix-doc-tools/lib.nix
@@ -1,7 +1,7 @@
 { lib, writeText, docbook_xsl_ns, fetchFromGitHub, stdenvNoCC
 , nodePackages, runCommand, docbook5, documentation-highlighter
 , libxml2, libxslt, zip, xmlformat, docbook-index, coreutils
-, jing, xmloscopy }:
+, jing, xmloscopy, findutils }:
 rec {
   version = lib.version;
 
@@ -107,6 +107,6 @@ rec {
 
   toolbox = rec {
     build = [ libxml2 libxslt zip xmlformat docbook-index coreutils ];
-    dev = build ++ [ jing xmloscopy ];
+    dev = build ++ [ jing xmloscopy findutils ];
   };
 }
