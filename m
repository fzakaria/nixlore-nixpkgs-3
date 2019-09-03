From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/81] nix-doc-tools: add hints about docs-debug
Date: Tue, 03 Sep 2019 17:42:39 +0000
Message-ID: <68020.patch.508951fabb5d@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/508951fabb5dea3421bad505cd092d88fdc5e6b6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                              |  9 ----
 doc/default.nix                           |  8 +++-
 doc/shell.nix                             |  5 +--
 pkgs/tools/misc/nix-doc-tools/default.nix | 50 ++++++++++++++++++++++-
 pkgs/tools/misc/nix-doc-tools/lib.nix     |  6 ++-
 5 files changed, 61 insertions(+), 17 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index dad2a03cea53..815370f22bd2 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -19,19 +19,10 @@ fix-misc-xml:
 	find . -iname '*.xml' -type f \
 		-exec ../nixos/doc/varlistentry-fixer.rb {} ';'
 
-.PHONY: clean
-clean:
-	rm -f ${MD_TARGETS} doc-support .version manual-full.xml functions/library/locations.xml functions/library/generated
-	rm -rf ./out/ ./highlightjs
-
 .PHONY: validate
 validate: manual-full.xml doc-support
 	jing doc-support/docbook.rng manual-full.xml
 
-
-doc-support: default.nix
-	nix-build -A doc-support --out-link ./doc-support
-
 %.section.xml: %.section.md
 	pandoc $^ -w docbook+smart \
 		-f markdown+smart \
diff --git a/doc/default.nix b/doc/default.nix
index adfeec13cb5d..8c58031b1043 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,4 +1,8 @@
-{ pkgs ? (import ./.. { }), nixpkgs ? { }}:
+{
+  pkgs ? (import ./.. { }),
+  nixpkgs ? { },
+  nix-shell ? false,
+}:
 let
 
   locationsXml = import ./doc-customisation/lib-function-locations.nix { inherit pkgs nixpkgs; };
@@ -14,10 +18,12 @@ in pkgs.nix-doc-tools
     locationsXml
     functionDocs
   ];
+  inherit nix-shell;
 
   nativeBuildInputs = with pkgs; [ pandoc findutils gnumake gnused ];
 
   preBuild = ''
+    rm -f ./functions/library/locations.xml ./functions/library/generated
     ln -fs $(realpath ./generated/function-locations.xml) ./functions/library/locations.xml
     ln -fs $(realpath ./generated/function-docs) ./functions/library/generated
 
diff --git a/doc/shell.nix b/doc/shell.nix
index 8ac2019f9d66..588f51ffe025 100644
--- a/doc/shell.nix
+++ b/doc/shell.nix
@@ -1,5 +1,2 @@
 { pkgs ? import ../. {} }:
-(import ./default.nix {}).overrideAttrs (x: {
-  buildInputs = x.buildInputs ++ [ pkgs.xmloscopy pkgs.ruby ];
-
-})
+(import ./default.nix { nix-shell = true; })
diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 5e1ae3f779dd..5f343c422bdc 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -7,6 +7,7 @@
   , combined-file-name ? "manual-full.xml"
   , nativeBuildInputs ? []
   , preBuild ? ""
+  , nix-shell ? false
 }:
 let
   doclib = callPackage ./lib.nix {};
@@ -16,6 +17,14 @@ let
     paths = [ doclib.standard-tools ] ++ generated-files;
   };
 
+  # a `docs-generate` command special for a nix-shell, since it
+  # uses `nix-build` instead of hard-coding a path.
+  tools.nix-shell-generate = writeShellScriptBin "docs-generate" ''
+    set -eux
+
+    nix-shell ${toString src} --run "docs-generate"
+  '';
+
   tools.generate = writeShellScriptBin "docs-generate" ''
     PATH=${lib.makeBinPath (doclib.toolbox.build ++ nativeBuildInputs)}
 
@@ -35,6 +44,40 @@ let
     )
   '';
 
+  tools.validate = writeShellScriptBin "docs-validate" ''
+    PATH=${lib.makeBinPath (doclib.toolbox.dev)}
+
+    set -eux
+
+    if [ ! -d ./generated ]; then
+      echo "Please run «docs-generate»"
+    fi
+
+    xmllint --nonet \
+      --xinclude \
+      --noxincludenode "${root-file-name}" \
+      --output "${combined-file-name}"
+
+     if jing ./generated/docbook.rng ${combined-file-name}; then
+       echo "OK!"
+     else
+       echo "Not OK. Try «docs-debug» if you need help."
+       exit 1
+     fi
+  '';
+
+  tools.debug = writeShellScriptBin "docs-debug" ''
+    PATH=${lib.makeBinPath (doclib.toolbox.dev)}
+
+    set -eux
+
+    if [ ! -d ./generated ]; then
+      echo "Please run «docs-generate»"
+    fi
+
+    xmloscopy --docbook5 ${root-file-name} ${combined-file-name}
+  '';
+
   tools.build = writeShellScriptBin "docs-build" ''
     PATH=${lib.makeBinPath (doclib.toolbox.build ++ nativeBuildInputs)}
 
@@ -51,6 +94,7 @@ let
 
     if [ ! -d ./generated ]; then
       echo "Please run «docs-generate»"
+      exit 1
     fi
 
     xmllint --nonet \
@@ -101,7 +145,11 @@ let
 in stdenvNoCC.mkDerivation {
   inherit name src;
 
-  buildInputs = [ tools.generate tools.build ];
+  buildInputs = [ tools.build ] ++ (if nix-shell then [
+    tools.nix-shell-generate tools.validate tools.debug
+  ] else [
+    tools.generate
+  ]) ;
 
   buildPhase = ''
     docs-generate
diff --git a/pkgs/tools/misc/nix-doc-tools/lib.nix b/pkgs/tools/misc/nix-doc-tools/lib.nix
index d139c714b410..c23ca4643459 100644
--- a/pkgs/tools/misc/nix-doc-tools/lib.nix
+++ b/pkgs/tools/misc/nix-doc-tools/lib.nix
@@ -1,6 +1,7 @@
 { lib, writeText, docbook_xsl_ns, fetchFromGitHub, stdenvNoCC
 , nodePackages, runCommand, docbook5, documentation-highlighter
-, libxml2, libxslt, zip, xmlformat, docbook-index, coreutils }:
+, libxml2, libxslt, zip, xmlformat, docbook-index, coreutils
+, jing, xmloscopy }:
 rec {
   version = lib.version;
 
@@ -104,7 +105,8 @@ rec {
     mv result $out
   '';
 
-  toolbox = {
+  toolbox = rec {
     build = [ libxml2 libxslt zip xmlformat docbook-index coreutils ];
+    dev = build ++ [ jing xmloscopy ];
   };
 }
