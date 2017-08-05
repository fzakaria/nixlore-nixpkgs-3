From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] lib/types: match lowercase descriptions of other types
Date: Sat, 05 Aug 2017 14:57:57 +0000
Message-ID: <27965.patch.e361d74a985f@nixpkgs.nixlore.dev>
In-Reply-To: <27965@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965/commits/e361d74a985f4a78d2bf46e16c3972981b016e46
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 01d82d31c83f..021641fdc229 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -122,17 +122,17 @@ rec {
         between = lowest: highest: assert lowest <= highest;
           addCheck int (x: x >= lowest && x <= highest) // {
             name = "intBetween";
-            description = "Integer between ${betweenDesc lowest highest}.";
+            description = "integer between ${betweenDesc lowest highest}";
           };
         ign = lowest: highest: name: docStart:
           between lowest highest // {
             inherit name;
-            description = docStart + " Between ${betweenDesc lowest highest}.";
+            description = docStart + "; between ${betweenDesc lowest highest}";
           };
         unsign = bit: range: ign 0 (range - 1)
-          "unsignedInt${toString bit}" "${toString bit} bit unsigned integer.";
+          "unsignedInt${toString bit}" "${toString bit} bit unsigned integer";
         sign = bit: range: ign (0 - (range / 2)) (range / 2 - 1)
-          "signedInt${toString bit}" "${toString bit} bit signed integer.";
+          "signedInt${toString bit}" "${toString bit} bit signed integer";
 
       in rec {
         /* An int with a fixed range.
