From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc: render lib.modules
Date: Sun, 20 Dec 2026 11:44:43 +0000
Message-ID: <605042.patch.bf4b5d76e517@nixpkgs.nixlore.dev>
In-Reply-To: <605042@nixpkgs.nixlore.dev>
References: <605042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605042/commits/bf4b5d76e51734b25eb12a2d100bda53d84e7b06
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/function-catalog.json | 56 ++++++++++++++++++++++++++++++++++++++-
 doc/redirects.json        |  3 +++
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/doc/function-catalog.json b/doc/function-catalog.json
index 84c965da2334..7dd165cd6f2e 100644
--- a/doc/function-catalog.json
+++ b/doc/function-catalog.json
@@ -10,6 +10,7 @@
     { "id": "lists", "description": "list manipulation functions" },
     { "id": "debug", "description": "debugging functions" },
     { "id": "options", "description": "NixOS / nixpkgs option handling" },
+    { "id": "modules", "description": "module system functions" },
     { "id": "path", "description": "path functions" },
     {
       "id": "fetchers",
@@ -123,6 +124,59 @@
         "trace"
       ]
     },
-    { "path": "lib.options", "file": "lib/options.nix", "groups": ["options"] }
+    { "path": "lib.options", "file": "lib/options.nix", "groups": ["options"] },
+    {
+      "path": "lib.modules",
+      "file": "lib/modules.nix",
+      "groups": ["modules"],
+      "mode": "deep",
+      "include": [
+        "defaultOrderPriority",
+        "defaultOverridePriority",
+        "doRename",
+        "evalModules",
+        "evalOptionValue",
+        "filterOverrides",
+        "filterOverrides'",
+        "fixMergeModules",
+        "fixupOptionType",
+        "importApply",
+        "importJSON",
+        "importTOML",
+        "mapAttrsOfSubmodule",
+        "mapDefinitionValue",
+        "mergeAttrDefinitionsWithPrio",
+        "mergeDefinitions",
+        "mergeOptionDecls",
+        "mkAfter",
+        "mkAliasAndWrapDefinitions",
+        "mkAliasAndWrapDefsWithPriority",
+        "mkAliasDefinitions",
+        "mkAliasIfDef",
+        "mkAliasOptionModule",
+        "mkAliasOptionModuleMD",
+        "mkAssert",
+        "mkBefore",
+        "mkChangedOptionModule",
+        "mkDefault",
+        "mkDefinition",
+        "mkDerivedConfig",
+        "mkFixStrictness",
+        "mkForce",
+        "mkIf",
+        "mkImageMediaOverride",
+        "mkMerge",
+        "mkMergedOptionModule",
+        "mkOptionDefault",
+        "mkOrder",
+        "mkOverride",
+        "mkRemovedOptionModule",
+        "mkRenamedOptionModule",
+        "mkRenamedOptionModuleWith",
+        "mkVMOverride",
+        "setDefaultModuleLocation",
+        "sortProperties"
+      ]
+    }
   ]
 }
diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..491f7333e474 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -768,6 +768,9 @@
   "sec-functions-library-options": [
     "index.html#sec-functions-library-options"
   ],
+  "sec-functions-library-modules": [
+    "index.html#sec-functions-library-modules"
+  ],
   "sec-functions-library-path": [
     "index.html#sec-functions-library-path"
   ],
