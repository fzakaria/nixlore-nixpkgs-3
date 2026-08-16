From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] lib.options: emit examples keyword in optionToDoc
Date: Sun, 16 Aug 2026 16:11:03 +0000
Message-ID: <553364.patch.0805b73f4d2a@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/0805b73f4d2a9985cd9bfcf559f0a332c84e220e
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 1 +
 lib/tests/misc.nix | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 8e261656aeee..bd60e35b1cc4 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -1043,6 +1043,7 @@ rec {
               removeAttrs doc (nonStandardKeys ++ optional (doc.description == null) "description")
               // tRes.schema
               // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }
+              // optionalAttrs (opt ? example && isJsonValue opt.example) { examples = [ opt.example ]; }
               // optionalAttrs (doc ? default) { ${ext "defaultText"} = doc.default; }
               // optionalAttrs (doc ? example) { ${ext "example"} = doc.example; }
               // optionalAttrs (doc ? relatedPackages) { ${ext "relatedPackages"} = doc.relatedPackages; }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index de917f8e1eb1..8c72e559c481 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3580,6 +3580,7 @@ runTests {
           options.boot.enable = lib.mkOption {
             type = lib.types.bool;
             default = false;
+            example = true;
             description = "Enable boot";
           };
           options.services.nginx.virtualHosts = lib.mkOption {
@@ -3656,6 +3657,8 @@ runTests {
         bootEnableHasNoName = !(optionDoc.properties.boot.properties.enable ? name);
         bootEnableReadOnly = optionDoc.properties.boot.properties.enable.readOnly;
         bootEnableDeclarations = optionDoc.properties.boot.properties.enable."x-declarations";
+        bootEnableExamples = optionDoc.properties.boot.properties.enable.examples;
+        bootEnableExample = optionDoc.properties.boot.properties.enable."x-example";
 
         # Submodule nesting via additionalProperties (for attrsOf submodule)
         vhostDescription =
@@ -3705,6 +3708,11 @@ runTests {
       bootEnableHasNoName = true;
       bootEnableReadOnly = false;
       bootEnableDeclarations = [ ];
+      bootEnableExamples = [ true ];
+      bootEnableExample = {
+        _type = "literalExpression";
+        text = "true";
+      };
 
       vhostDescription = "Virtual hosts";
       vhostType = "object";
