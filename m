From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] lib/types: add port type
Date: Sat, 05 Aug 2017 14:57:51 +0000
Message-ID: <27965.patch.af2c2deaecdf@nixpkgs.nixlore.dev>
In-Reply-To: <27965@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965/commits/af2c2deaecdfe23fd74340bd270f44d407a85751
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 3dc99cd36f27..cd59a00cfd86 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -120,16 +120,16 @@ rec {
         };
 
         betweenDesc = lowest: highest:
-          "${toString lowest} and ${toString highest} (both inclusive).";
+          "${toString lowest} and ${toString highest} (both inclusive)";
         between = lowest: highest: assert lowest <= highest;
           addCheck int (x: x >= lowest && x <= highest) // {
             name = "intBetween";
-            description = "Integer between ${betweenDesc lowest highest}";
+            description = "Integer between ${betweenDesc lowest highest}.";
           };
         ign = lowest: highest: name: docStart:
           between lowest highest // {
             inherit name;
-            description = docStart + " Between ${betweenDesc lowest highest}";
+            description = docStart + " Between ${betweenDesc lowest highest}.";
           };
         unsign = bit: range: ign 0 (range - 1)
           "unsignedInt${toString bit}" "${toString bit} bit unsigned integer.";
@@ -137,7 +137,7 @@ rec {
           "signedInt${toString bit}" "${toString bit} bit signed integer.";
 
       in rec {
-        /* an int with a fixed range
+        /* An int with a fixed range.
         *
         * Example:
         *   (ints.between 0 100).check (-1)
@@ -167,6 +167,9 @@ rec {
 
       };
 
+    /* A network port number */
+    port = ints.unsigned16;
+
     str = mkOptionType {
       name = "str";
       description = "string";
