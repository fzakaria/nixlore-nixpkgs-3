From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] lib/types: signed -> s, unsigned -> u, remove signed alias
Date: Sat, 05 Aug 2017 14:57:54 +0000
Message-ID: <27965.patch.66f9c602fae3@nixpkgs.nixlore.dev>
In-Reply-To: <27965@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965/commits/66f9c602fae32d4d82f7f16ea77aa2c395be6492
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mirrors the way it’s done in modern low-level languages like Rust (by input of
@nbp).
Removes the signed alias for int.
---
 lib/types.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index df141885f954..01d82d31c83f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -107,18 +107,16 @@ rec {
       merge = mergeEqualOption;
     };
 
-    int = ints.signed;
+    int = mkOptionType rec {
+        name = "int";
+        description = "signed integer";
+        check = isInt;
+        merge = mergeOneOption;
+      };
 
     # specialized subdomains of int
     ints =
       let
-        int = mkOptionType rec {
-          name = "int";
-          description = "signed integer";
-          check = isInt;
-          merge = mergeOneOption;
-        };
-
         betweenDesc = lowest: highest:
           "${toString lowest} and ${toString highest} (both inclusive)";
         between = lowest: highest: assert lowest <= highest;
@@ -153,18 +151,16 @@ rec {
           name = "unsignedInt";
           description = "unsigned integer, meaning >=0";
         };
-        unsigned8 = unsign 8 256;
-        unsigned16 = unsign 16 65536;
-        unsigned32 = unsign 32 4294967296;
+        u8 = unsign 8 256;
+        u16 = unsign 16 65536;
+        u32 = unsign 32 4294967296;
         # the biggest int the nix lexer accepts is 9223372036854775808
         # the smallest int the nix lexer accepts is -9223372036854775807
         # unsigned64 = unsign 64 18446744073709551616;
 
-        signed = int;
-        signed8 = sign 8 256;
-        signed16 = sign 16 65536;
-        signed32 = sign 32 4294967296;
-
+        s8 = sign 8 256;
+        s16 = sign 16 65536;
+        s32 = sign 32 4294967296;
       };
 
     str = mkOptionType {
