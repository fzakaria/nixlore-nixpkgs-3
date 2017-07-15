From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] include missing doc code
Date: Sat, 15 Jul 2017 03:18:24 +0000
Message-ID: <27394.patch.9a7ec5589c37@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/9a7ec5589c376720ca2ad5f2295ea8d95bd75b2c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 22 ++++++++++++++++++++--
 lib/default.nix |  1 +
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 8d67d0b2166f..8c55184dad8c 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -4,7 +4,9 @@ let
   sources = lib.sourceFilesBySuffices ./. [".xml"];
   sources-langs = ./languages-frameworks;
 
-  libDocFragments = lib.mapAttrsToList
+  attrsOnly = attrset: lib.filterAttrs (k: v: builtins.isAttrs v) attrset;
+
+  libSetDocFragments = libset: lib.mapAttrsToList
     (name: value:
       let
         pos = builtins.unsafeGetAttrPos name lib;
@@ -17,7 +19,23 @@ let
         </section>
       ''
     )
-    lib.docs;
+    (if builtins.hasAttr "docs" libset then libset.docs else {});
+
+  libDocFragments = lib.mapAttrsToList
+    (name: value:
+      let
+        docs = (lib.strings.concatStrings (libSetDocFragments value));
+      in if builtins.stringLength docs == 0
+      then ""
+      else ''
+        <section>
+          <title>${name}</title>
+
+          ${docs}
+        </section>
+      ''
+    )
+    (attrsOnly lib);
 
   libListDocs = pkgs.writeTextDir "lib-funcs.xml"
     ''
diff --git a/lib/default.nix b/lib/default.nix
index 3e30ec515fcb..49e0928d1fcb 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -37,6 +37,7 @@ let
 
     # misc
     debug = callLibs ./debug.nix;
+    docs = callLibs ./docs.nix;
 
     generators = callLibs ./generators.nix;
     misc = callLibs ./deprecated.nix;
