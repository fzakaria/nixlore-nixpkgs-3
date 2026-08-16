From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] lib.options: unwrap nullOr freeformType in optionToDoc
Date: Sun, 16 Aug 2026 16:10:59 +0000
Message-ID: <553364.patch.b135db11c181@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/b135db11c181e14f7c663ace15b6cfb584857bf5
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 15 ++++++++++++---
 lib/tests/misc.nix |  9 ++++++++-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 82e9076fc307..3467f64ca409 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -859,11 +859,20 @@ rec {
             }
           else if name == "submodule" then
             let
-              ffRes =
-                if nested ? freeformType && nested.freeformType.nestedTypes ? elemType then
-                  typeToSchema' seen' nested.freeformType.nestedTypes.elemType { }
+              rawFf = nested.freeformType or null;
+              ffType =
+                if rawFf != null && (toLower (rawFf.name or "")) == "nullor" && rawFf.nestedTypes ? elemType then
+                  rawFf.nestedTypes.elemType
+                else
+                  rawFf;
+              ffElemType =
+                if
+                  ffType != null && hasInfix "attrsof" (toLower (ffType.name or "")) && ffType.nestedTypes ? elemType
+                then
+                  ffType.nestedTypes.elemType
                 else
                   null;
+              ffRes = if ffElemType != null then typeToSchema' seen' ffElemType { } else null;
               freeform =
                 if !nested ? freeformType then
                   false
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1f43b5065405..a85afe4eada6 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3621,6 +3621,11 @@ runTests {
           options.funcTest = lib.mkOption {
             type = lib.types.functionTo lib.types.int;
           };
+          options.freeformNullOrSub = lib.mkOption {
+            type = lib.types.submodule {
+              freeformType = lib.types.nullOr (lib.types.attrsOf lib.types.int);
+            };
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3669,6 +3674,7 @@ runTests {
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
         freeformRequired = optionDoc.properties.freeformSub.required;
         freeformOpenAdditionalProps = optionDoc.properties.freeformOpenSub.additionalProperties;
+        freeformNullOrType = optionDoc.properties.freeformNullOrSub.additionalProperties.type;
 
         # Parity check: verify foldOptionSet preserves optionAttrSetToDocList traversal
         docListCount = length docList;
@@ -3705,8 +3711,9 @@ runTests {
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
       freeformOpenAdditionalProps = true;
+      freeformNullOrType = "integer";
 
-      docListCount = 25;
+      docListCount = 30;
     };
   };
 
