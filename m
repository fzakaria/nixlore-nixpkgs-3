From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lib.options: emit readOnly as x-readOnly in optionToDoc
Date: Sun, 16 Aug 2026 16:10:58 +0000
Message-ID: <553364.patch.119d6d0d96c2@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/119d6d0d96c2bb36968242a38139a9515bb693be
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161058.YvwInF_pnyxMrqEqPF8AZKsGXYlIcuOERnOtoPuPCog@z>

---
 lib/options.nix    | 10 ++++++----
 lib/tests/misc.nix |  6 +++---
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index e7c829a2de11..f0d36904217c 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -970,16 +970,18 @@ rec {
                 { };
             extFields = {
               nixType = doc.type;
-              inherit (doc) declarations internal visible;
+              inherit (doc)
+                declarations
+                internal
+                readOnly
+                visible
+                ;
             }
             // optionalAttrs (doc ? default) { defaultText = doc.default; }
             // optionalAttrs (doc ? example) { inherit (doc) example; }
             // optionalAttrs (doc ? relatedPackages) { inherit (doc) relatedPackages; };
             schema =
               tRes.schema
-              // {
-                inherit (doc) readOnly;
-              }
               // optionalAttrs (doc.description != null) { inherit (doc) description; }
               // optionalAttrs (defaultVal ? default && isJsonValue defaultVal.default) defaultVal
               // optionalAttrs (opt ? example && isJsonValue opt.example) { examples = [ opt.example ]; }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 50da8a905fe1..700c1bd7f949 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3620,7 +3620,6 @@ runTests {
         default = false;
         description = "Enable boot";
         examples = [ true ];
-        readOnly = false;
         type = "boolean";
         x-declarations = [ ];
         x-defaultText = {
@@ -3633,6 +3632,7 @@ runTests {
         };
         x-internal = false;
         x-nixType = "boolean";
+        x-readOnly = false;
         x-visible = true;
       };
       noDescHasDescription = false;
@@ -3647,11 +3647,11 @@ runTests {
         stripMeta =
           s:
           removeAttrs s [
-            "readOnly"
             "x-declarations"
             "x-defaultText"
             "x-internal"
             "x-nixType"
+            "x-readOnly"
             "x-visible"
           ];
         doc =
@@ -3985,12 +3985,12 @@ runTests {
     expected = {
       prefixedKeys = [
         "default"
-        "readOnly"
         "type"
         "x-declarations"
         "x-defaultText"
         "x-internal"
         "x-nixType"
+        "x-readOnly"
         "x-visible"
       ];
       bareKeys = [
