From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib: add makeOverridableWithName
Date: Sat, 09 May 2020 14:54:54 +0000
Message-ID: <87394.patch.8c0901eb45e1@nixpkgs.nixlore.dev>
In-Reply-To: <87394@nixpkgs.nixlore.dev>
References: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394/commits/8c0901eb45e1e118fec0d6e3326b8a9249306da3
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 25 ++++++++++++++++++++++---
 lib/default.nix       |  2 +-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index dc5dd7691976..bee7b2de0aff 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -55,16 +55,33 @@ rec {
        nix-repl> y = lib.makeOverridable x { a = 1; b = 2; }
 
        nix-repl> y
-       { override = «lambda»; overrideDerivation = «lambda»; result = 3; }
+       { override = { ... }; overrideDerivation = «lambda»; result = 3; }
 
        nix-repl> y.override { a = 10; }
-       { override = «lambda»; overrideDerivation = «lambda»; result = 12; }
+       { override = { ... }; overrideDerivation = «lambda»; result = 12; }
 
      Please refer to "Nixpkgs Contributors Guide" section
      "<pkg>.overrideDerivation" to learn about `overrideDerivation` and caveats
      related to its use.
   */
-  makeOverridable = f: origArgs:
+  makeOverridable = makeOverridableWithName null;
+
+
+  /* `makeOverridableWithName` takes a function from attribute set to attribute
+     set and injects a `override` attribute and a optional `name` attribute
+     which can be used to override arguments of the function.
+
+       nix-repl> x = {a, b}: { result = a + b; }
+
+       nix-repl> y = lib.makeOverridableWithName "update" x { a = 1; b = 2; }
+
+       nix-repl> y
+       { override = { ... }; overrideDerivation = «lambda»; result = 3; update = «repeated»; }
+
+       nix-repl> y.update { a = 10; }
+       { override = { ... }; overrideDerivation = «lambda»; result = 12; }
+  */
+  makeOverridableWithName = name: f: origArgs:
     let
       result = f origArgs;
 
@@ -81,6 +98,7 @@ rec {
       if builtins.isAttrs result then
         result // {
           override = overrideArgs;
+          ${name} = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
             overrideResult (x: x.overrideAttrs fdrv);
@@ -89,6 +107,7 @@ rec {
         # Transform the result into a functor while propagating its arguments
         lib.setFunctionArgs result (lib.functionArgs result) // {
           override = overrideArgs;
+          ${name} = overrideArgs;
         }
       else result;
 
diff --git a/lib/default.nix b/lib/default.nix
index d00c4abec0a9..908dcbba29a3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -101,7 +101,7 @@ let
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
-      makeScope;
+      makeScope makeOverridableWithName;
     inherit (meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet;
