From: "Gabriel Gonzalez" <gabriel@awakenetworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Use `with` consistently
Date: Sat, 14 Oct 2017 03:23:45 +0000
Message-ID: <30399.patch.142e034b8490@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399/commits/142e034b84905b0ed8dda34071fecee2a8ed4a74
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as suggested by @taktoa
---
 doc/bootstrap.xml | 77 +++++++++++++++++++++++------------------------
 1 file changed, 37 insertions(+), 40 deletions(-)

diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
index 733e7d192483..5d28a0ea03ae 100644
--- a/doc/bootstrap.xml
+++ b/doc/bootstrap.xml
@@ -80,47 +80,44 @@ with rec {
   };
 
   stage1 = import stage1-path { inherit system; config = {}; };
+
+  paths = 
+    builtins.filter (f: "default.nix" != f)
+      (builtins.attrNames
+        (builtins.readDir ./.));
+
+  toKeyVal = file: {
+    name = builtins.replaceStrings [ ".json" ] [ "" ] file;
+
+    value = 
+      let
+        json = builtins.fromJSON (builtins.readFile (./. + "/${file}"));
+      in
+        stage1.fetchFromGitHub {
+          owner = "NixOS";
+          repo  = "nixpkgs";
+          inherit (json) rev sha256;
+        };
+  };
+
+  pinnedNixpkgs = builtins.listToAttrs(map toKeyVal paths);
 };
 
-let
-  pinnedNixpkgs =
-    let
-      paths = 
-        builtins.filter (f: "default.nix" != f)
-          (builtins.attrNames
-            (builtins.readDir ./.));
-
-      toKeyVal = file: {
-        name = builtins.replaceStrings [ ".json" ] [ "" ] file;
-
-        value = 
-          let
-            json = builtins.fromJSON (builtins.readFile (./. + "/${file}"));
-          in
-            stage1.fetchFromGitHub {
-              owner = "NixOS";
-              repo  = "nixpkgs";
-              inherit (json) rev sha256;
-            };
-      };
-    in
-      builtins.listToAttrs(map toKeyVal paths);
-in
-  # The resulting attribute set given by `pinnedNixpkgs` provides the
-  # `fetchFromGitHub` derivation for each `*.json` file within this
-  # directory keyed by its filename without the `.json` extension.
-  #
-  # e.g: If this directory were to contain these `.json` files:
-  #
-  # .
-  # ├── 16_09.json
-  # ├── 17_03.json
-  # └── 17_09.json
-  #
-  # ... then this file would produce this attribute set:
-  #
-  # $ nix-instantiate --eval --expr 'import ./default.nix'
-  # { 16_09 = <CODE>; 17_03 = <CODE>; 17_09 = <CODE>; }
-  pinnedNixpkgs
+# The resulting attribute set given by `pinnedNixpkgs` provides the
+# `fetchFromGitHub` derivation for each `*.json` file within this
+# directory keyed by its filename without the `.json` extension.
+#
+# e.g: If this directory were to contain these `.json` files:
+#
+# .
+# ├── 16_09.json
+# ├── 17_03.json
+# └── 17_09.json
+#
+# ... then this file would produce this attribute set:
+#
+# $ nix-instantiate --eval --expr 'import ./default.nix'
+# { 16_09 = <CODE>; 17_03 = <CODE>; 17_09 = <CODE>; }
+pinnedNixpkgs
 ]]></programlisting>
 </chapter>
