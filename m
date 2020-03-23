From: "Robert Pearce" <me@robertwpearce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rename stringToValidNixPath to sanitizeNixPath
Date: Mon, 23 Mar 2020 15:55:55 +0000
Message-ID: <83223.patch.5de6f4572ced@nixpkgs.nixlore.dev>
In-Reply-To: <83223@nixpkgs.nixlore.dev>
References: <83223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83223/commits/5de6f4572ced3587f3e83147c350202d841c623f
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix    |  8 ++++----
 lib/tests/misc.nix | 12 ++++++------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index d38d1fe85370..093881c5cdac 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -681,16 +681,16 @@ rec {
 
   /* Determines a valid nix store name for a path.
 
-     Type: stringToValidNixPath :: string -> string -> string
+     Type: sanitizeNixPath :: string -> string -> string
 
      Example:
-       stringToValidNixPath "foo_" ".stack/config.yml"
+       sanitizeNixPath "foo_" ".stack/config.yml"
        => "foo_.stackconfig.yml"
-       stringToValidNixPath "  " ".stack/config.yml"
+       sanitizeNixPath "  " ".stack/config.yml"
        => "safePrefix_.stackconfig.yml"
   */
 
-  stringToValidNixPath = prefix: path:
+  sanitizeNixPath = prefix: path:
     let
       safePrefix = if replaceStrings [" "] [""] prefix == "" then "safePrefix_" else prefix;
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 97af76230aab..ce7e4f7a2e4d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -127,18 +127,18 @@ runTests {
     expected = [ "2001" "db8" "0" "0042" "" "8a2e" "370" "" ];
   };
 
-  testStringToValidNixPath = {
-    expr = strings.stringToValidNixPath "foo_" ".stack/config.yml";
+  testSanitizeNixPath = {
+    expr = strings.sanitizeNixPath "foo_" ".stack/config.yml";
     expected = "foo_.stackconfig.yml";
   };
 
-  testStringToValidNixPathEmpty = {
-    expr = strings.stringToValidNixPath "" ".test9+8.7=6?5_4^3'2|1/foo.BAZ";
+  testSanitizeNixPathEmpty = {
+    expr = strings.sanitizeNixPath "" ".test9+8.7=6?5_4^3'2|1/foo.BAZ";
     expected = "safePrefix_.test9+8.7=6?5_4321foo.BAZ";
   };
 
-  testStringToValidNixPathEmptySpaces = {
-    expr = strings.stringToValidNixPath "   " ".test9+8.7=6?5_4^3'2|1/FOO.baz";
+  testSanitizeNixPathEmptySpaces = {
+    expr = strings.sanitizeNixPath "   " ".test9+8.7=6?5_4^3'2|1/FOO.baz";
     expected = "safePrefix_.test9+8.7=6?5_4321FOO.baz";
   };
 
