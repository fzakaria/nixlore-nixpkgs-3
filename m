From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lib.options: use oneOf for attrTag in optionToDoc
Date: Sun, 16 Aug 2026 16:10:58 +0000
Message-ID: <553364.patch.e60762f89112@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/e60762f891124bb46c01e5565334a9b80af5702c
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 20 ++++++++++++++++++++
 lib/tests/misc.nix | 10 ++++++++--
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 91263552841c..82e9076fc307 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -32,6 +32,7 @@ let
     attrValues
     catAttrs
     foldlAttrs
+    mapAttrsToList
     optionalAttrs
     showAttrPath
     ;
@@ -837,6 +838,25 @@ rec {
               type = "object";
               additionalProperties = true;
             }
+          else if name == "attrtag" then
+            let
+              props = (subDocs.schema or subDocs).properties or { };
+              choices = mapAttrsToList (tagName: tagSchema: {
+                type = "object";
+                properties = {
+                  ${tagName} = tagSchema;
+                };
+                required = [ tagName ];
+                additionalProperties = false;
+              }) props;
+            in
+            {
+              schema = {
+                oneOf = choices;
+              };
+              defs = subDocs.defs or { };
+              referenced = subDocs.referenced or [ ];
+            }
           else if name == "submodule" then
             let
               ffRes =
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fd3cce8adbf2..1f43b5065405 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3654,9 +3654,12 @@ runTests {
         vhostSubOptionType =
           optionDoc.properties.services.properties.nginx.properties.virtualHosts.additionalProperties.properties.enableSSL.type;
 
-        # attrTag nesting
+        # attrTag nesting via oneOf
         attrTagDescription = optionDoc.properties.tagTest.description;
-        attrTagSubOptionType = optionDoc.properties.tagTest.properties.tagA.type;
+        attrTagHasOneOf = optionDoc.properties.tagTest ? oneOf;
+        attrTagSubOptionType = (builtins.head optionDoc.properties.tagTest.oneOf).properties.tagA.type;
+        attrTagRequired = (builtins.head optionDoc.properties.tagTest.oneOf).required;
+        attrTagAdditionalProps = (builtins.head optionDoc.properties.tagTest.oneOf).additionalProperties;
 
         # Function type handling
         funcTestHasNoType = !(optionDoc.properties.funcTest ? type);
@@ -3691,7 +3694,10 @@ runTests {
       vhostSubOptionType = "boolean";
 
       attrTagDescription = "AttrTag test option";
+      attrTagHasOneOf = true;
       attrTagSubOptionType = "boolean";
+      attrTagRequired = [ "tagA" ];
+      attrTagAdditionalProps = false;
 
       funcTestHasNoType = true;
 
