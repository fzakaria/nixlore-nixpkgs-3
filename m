From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.options: treat functionTo as unconstrained in optionToDoc
Date: Sun, 16 Aug 2026 16:10:57 +0000
Message-ID: <553364.patch.f6d200c04001@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/f6d200c0400150acf67ff7291314c5ff7dd663cb
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    |  2 ++
 lib/tests/misc.nix | 10 +++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index eb2fe2a411c1..91263552841c 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -859,6 +859,8 @@ rec {
               defs = (subDocs.defs or { }) // (if ffRes != null then ffRes.defs else { });
               referenced = (subDocs.referenced or [ ]) ++ (if ffRes != null then ffRes.referenced else [ ]);
             }
+          else if name == "functionto" then
+            mkLeaf { }
           else if nested ? elemType then
             elemRes
           else
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 27dcfdf642ce..fd3cce8adbf2 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3618,6 +3618,9 @@ runTests {
               freeformType = lib.types.attrs;
             };
           };
+          options.funcTest = lib.mkOption {
+            type = lib.types.functionTo lib.types.int;
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3655,6 +3658,9 @@ runTests {
         attrTagDescription = optionDoc.properties.tagTest.description;
         attrTagSubOptionType = optionDoc.properties.tagTest.properties.tagA.type;
 
+        # Function type handling
+        funcTestHasNoType = !(optionDoc.properties.funcTest ? type);
+
         # Freeform submodule additionalProperties & required
         freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
@@ -3687,12 +3693,14 @@ runTests {
       attrTagDescription = "AttrTag test option";
       attrTagSubOptionType = "boolean";
 
+      funcTestHasNoType = true;
+
       freeformAdditionalType = "string";
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
       freeformOpenAdditionalProps = true;
 
-      docListCount = 24;
+      docListCount = 25;
     };
   };
 
