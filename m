From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] lib.options: percent-encode $ref pointers in optionToDoc
Date: Sun, 16 Aug 2026 16:11:00 +0000
Message-ID: <553364.patch.baefc46ff6e0@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/baefc46ff6e04a5b06246515b9ecf1c235890f66
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 3 ++-
 lib/tests/misc.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 3467f64ca409..7260417e318d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -39,6 +39,7 @@ let
   inherit (lib.strings)
     concatMapStrings
     concatStringsSep
+    escapeURL
     hasInfix
     hasPrefix
     isStringLike
@@ -713,7 +714,7 @@ rec {
 
   flattenAnyOf = list: unique (concatMap (s: if s ? anyOf then flattenAnyOf s.anyOf else [ s ]) list);
 
-  escapeJsonPointer = replaceStrings [ "~" "/" ] [ "~0" "~1" ];
+  escapeJsonPointer = s: escapeURL (replaceStrings [ "~" "/" ] [ "~0" "~1" ] s);
 
   typeToSchema' =
     seen: type: subDocs:
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index a85afe4eada6..5b67cb0a7c24 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3989,7 +3989,7 @@ runTests {
     expected = {
       hasSchema = true;
       hasDefs = true;
-      treeRef = "#/$defs/JSON value";
+      treeRef = "#/$defs/JSON%20value";
       treeNixType = "JSON value";
       slashTreeRef = "#/$defs/tree~1node";
       slashTreeNixType = "tree/node";
