From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lib/types-simple: improve indentation a bit
Date: Sat, 17 Mar 2018 15:20:23 +0000
Message-ID: <37252.patch.58a32c82a3a5@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/58a32c82a3a52fb15707c73fce1d14f1559df3ea
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types-simple.nix | 48 ++++++++++++++++++++++----------------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/lib/types-simple.nix b/lib/types-simple.nix
index 68a07745aaaa..831d3517b35e 100644
--- a/lib/types-simple.nix
+++ b/lib/types-simple.nix
@@ -314,34 +314,34 @@ let
     # opt and rec fields must not contain the same fields
     assert (lib.intersectLists reqfs optfs == []);
     mkBaseType {
-    name = "product";
-    description = "{ " +
-      lib.concatStringsSep ", "
-        (  lib.mapAttrsToList (n: t: "${n}: ${describe t}") req
-        ++ lib.mapAttrsToList (n: t: "[${n}: ${describe t}]") opt
-        # TODO: maybe but this at the beginning: [ …,
-        # so that it’s easier to see that an attrset is open
-        ++ lib.optional open "…")
-      + " }";
-    check = v:
+      name = "product";
+      description = "{ " +
+        lib.concatStringsSep ", "
+          (  lib.mapAttrsToList (n: t: "${n}: ${describe t}") req
+          ++ lib.mapAttrsToList (n: t: "[${n}: ${describe t}]") opt
+          # TODO: maybe but this at the beginning: [ …,
+          # so that it’s easier to see that an attrset is open
+          ++ lib.optional open "…")
+        + " }";
+      check = v:
         let vfs = builtins.attrNames v; in
         lib.foldl lib.and (builtins.isAttrs v) [
-      # if there’s only required fields, this is an optimization
-        (opt == {} && !open -> reqfs == vfs)
-        # all required fields have to exist in the value
-        # reqfs - vfs
-        (lib.subtractLists vfs reqfs == [])
-        # whithout req, and if the product is not open
-        # only opt fields must be in the value
-        # (vfs - reqfs) - otfs
-        (!open -> [] == lib.subtractLists optfs
-                          (lib.subtractLists reqfs vfs))
-      ];
-    variant = variants.product;
-    extraFields = {
+          # if there’s only required fields, this is an optimization
+          (opt == {} && !open -> reqfs == vfs)
+          # all required fields have to exist in the value
+          # reqfs - vfs
+          (lib.subtractLists vfs reqfs == [])
+          # whithout req, and if the product is not open
+          # only opt fields must be in the value
+          # (vfs - reqfs) - otfs
+          (!open -> [] == lib.subtractLists optfs
+                            (lib.subtractLists reqfs vfs))
+        ];
+      variant = variants.product;
+      extraFields = {
         inherit opt req open;
+      };
     };
-  };
 
   # sum type with alternatives of the specified types
   # sum { left = string; right = bool; }:
