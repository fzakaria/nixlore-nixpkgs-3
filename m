From: "Robert Pearce" <me@robertwpearce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nixpkgs/lib/strings: add stringToValidNixPath
Date: Mon, 23 Mar 2020 15:55:54 +0000
Message-ID: <83223.patch.f025ee608da5@nixpkgs.nixlore.dev>
In-Reply-To: <83223@nixpkgs.nixlore.dev>
References: <83223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223/commits/f025ee608da5e08e97ef280a629a9242991ce1c5
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using tools like nixpkgs.lib.attrsets.mapAttrsToList
and trying to build derivations where nix store file names
are to be created, set attributes like ".stack/config.yml"
are invalid, so stringToValidNixPath cleans them up to allow
them to be created in the nix store.
---
 lib/strings.nix    | 31 +++++++++++++++++++++++++++++--
 lib/tests/misc.nix | 15 +++++++++++++++
 2 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 4f9509ffe7c0..d38d1fe85370 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2,13 +2,13 @@
 { lib }:
 let
 
-inherit (builtins) length;
+inherit (builtins) genList length;
 
 in
 
 rec {
 
-  inherit (builtins) stringLength substring head tail isString replaceStrings;
+  inherit (builtins) head isString replaceStrings stringLength substring tail;
 
   /* Concatenate a list of strings.
 
@@ -678,4 +678,31 @@ rec {
        => "1.0"
   */
   fileContents = file: removeSuffix "\n" (builtins.readFile file);
+
+  /* Determines a valid nix store name for a path.
+
+     Type: stringToValidNixPath :: string -> string -> string
+
+     Example:
+       stringToValidNixPath "foo_" ".stack/config.yml"
+       => "foo_.stackconfig.yml"
+       stringToValidNixPath "  " ".stack/config.yml"
+       => "safePrefix_.stackconfig.yml"
+  */
+
+  stringToValidNixPath = prefix: path:
+    let
+      safePrefix = if replaceStrings [" "] [""] prefix == "" then "safePrefix_" else prefix;
+
+      listToEmptyStrings = list: genList (x: "") (length list);
+
+      safeChars = lowerChars ++ upperChars ++ stringToCharacters "0123456789+.=?_";
+      safeCharsEmpty = listToEmptyStrings safeChars;
+
+      unsafeChars = stringToCharacters (replaceStrings safeChars safeCharsEmpty path);
+      unsafeCharsEmpty = listToEmptyStrings unsafeChars;
+
+      validPath = replaceStrings unsafeChars unsafeCharsEmpty path;
+    in
+      "${safePrefix}${validPath}";
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 739c5d5fe15d..97af76230aab 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -127,6 +127,21 @@ runTests {
     expected = [ "2001" "db8" "0" "0042" "" "8a2e" "370" "" ];
   };
 
+  testStringToValidNixPath = {
+    expr = strings.stringToValidNixPath "foo_" ".stack/config.yml";
+    expected = "foo_.stackconfig.yml";
+  };
+
+  testStringToValidNixPathEmpty = {
+    expr = strings.stringToValidNixPath "" ".test9+8.7=6?5_4^3'2|1/foo.BAZ";
+    expected = "safePrefix_.test9+8.7=6?5_4321foo.BAZ";
+  };
+
+  testStringToValidNixPathEmptySpaces = {
+    expr = strings.stringToValidNixPath "   " ".test9+8.7=6?5_4^3'2|1/FOO.baz";
+    expected = "safePrefix_.test9+8.7=6?5_4321FOO.baz";
+  };
+
   testSplitVersionSingle = {
     expr = versions.splitVersion "1";
     expected = [ "1" ];
