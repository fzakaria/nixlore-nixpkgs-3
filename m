From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] lib.options: use type list for nullOr primitives in optionToDoc
Date: Sun, 16 Aug 2026 16:11:01 +0000
Message-ID: <553364.patch.43fbf14e8f8a@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/43fbf14e8f8a876d8ead72560ba970d9b8aecaad
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 22 +++++++++++++++++++---
 lib/tests/misc.nix | 13 ++++++++++++-
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 7260417e318d..3edc4512d8f7 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -804,10 +804,26 @@ rec {
               }
             )
           else if name == "nullor" then
-            combineAnyOf [
-              (mkLeaf { type = "null"; })
+            if
+              elemRes.schema ? type
+              && isString elemRes.schema.type
+              && !elemRes.schema ? properties
+              && !elemRes.schema ? items
+            then
               elemRes
-            ]
+              // {
+                schema = elemRes.schema // {
+                  type = [
+                    elemRes.schema.type
+                    "null"
+                  ];
+                };
+              }
+            else
+              combineAnyOf [
+                (mkLeaf { type = "null"; })
+                elemRes
+              ]
           else if name == "either" then
             combineAnyOf [
               (typeToSchema' seen' nested.left { })
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 5b67cb0a7c24..97c272026141 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3626,6 +3626,9 @@ runTests {
               freeformType = lib.types.nullOr (lib.types.attrsOf lib.types.int);
             };
           };
+          options.nullStr = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3669,6 +3672,9 @@ runTests {
         # Function type handling
         funcTestHasNoType = !(optionDoc.properties.funcTest ? type);
 
+        # NullOr primitive handling
+        nullStrType = optionDoc.properties.nullStr.type;
+
         # Freeform submodule additionalProperties & required
         freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
@@ -3707,13 +3713,18 @@ runTests {
 
       funcTestHasNoType = true;
 
+      nullStrType = [
+        "string"
+        "null"
+      ];
+
       freeformAdditionalType = "string";
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
       freeformOpenAdditionalProps = true;
       freeformNullOrType = "integer";
 
-      docListCount = 30;
+      docListCount = 31;
     };
   };
 
