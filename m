From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] lib.options: set type object on all submodules in optionToDoc
Date: Sun, 16 Aug 2026 16:11:02 +0000
Message-ID: <553364.patch.6011c6d53c8d@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/6011c6d53c8d679ccb1a069bef0b3832ea324655
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    |  6 +++++-
 lib/tests/misc.nix | 11 ++++++++++-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 3edc4512d8f7..8e261656aeee 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -899,7 +899,11 @@ rec {
                   true;
             in
             {
-              schema = (subDocs.schema or subDocs) // {
+              schema = {
+                type = "object";
+              }
+              // (subDocs.schema or subDocs)
+              // {
                 additionalProperties = freeform;
               };
               defs = (subDocs.defs or { }) // (if ffRes != null then ffRes.defs else { });
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 97c272026141..de917f8e1eb1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3629,6 +3629,9 @@ runTests {
           options.nullStr = lib.mkOption {
             type = lib.types.nullOr lib.types.str;
           };
+          options.emptySub = lib.mkOption {
+            type = lib.types.submodule { };
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3679,8 +3682,11 @@ runTests {
         freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
         freeformRequired = optionDoc.properties.freeformSub.required;
+        freeformOpenSubType = optionDoc.properties.freeformOpenSub.type;
         freeformOpenAdditionalProps = optionDoc.properties.freeformOpenSub.additionalProperties;
         freeformNullOrType = optionDoc.properties.freeformNullOrSub.additionalProperties.type;
+        emptySubType = optionDoc.properties.emptySub.type;
+        emptySubAdditionalProps = optionDoc.properties.emptySub.additionalProperties;
 
         # Parity check: verify foldOptionSet preserves optionAttrSetToDocList traversal
         docListCount = length docList;
@@ -3721,10 +3727,13 @@ runTests {
       freeformAdditionalType = "string";
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
+      freeformOpenSubType = "object";
       freeformOpenAdditionalProps = true;
       freeformNullOrType = "integer";
+      emptySubType = "object";
+      emptySubAdditionalProps = false;
 
-      docListCount = 31;
+      docListCount = 36;
     };
   };
 
