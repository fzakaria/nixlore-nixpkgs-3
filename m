From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/14]_lib/types-simple:_enable_=E2=80=9Copen=E2=80=9D_p?= =?utf-8?q?roducts?=
Date: Sat, 17 Mar 2018 15:20:18 +0000
Message-ID: <37252.patch.8fc59461ebea@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/8fc59461ebea799cbe4bc302fc2faa651e8b236e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open products can have additional fields in the actual value, which always
succeed in the type check (effectively default to `any`).
---
 lib/tests/types-simple.nix |  8 ++++++++
 lib/types-simple.nix       | 29 ++++++++++++++++++++---------
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
index d63a4240eb78..a672c14656c0 100644
--- a/lib/tests/types-simple.nix
+++ b/lib/tests/types-simple.nix
@@ -138,6 +138,14 @@ in lib.runTests ({
     { p = { x = 23; }; } # missing the required p.y
     { p = (err (product { x = int; y = bool; }) { x = 23; }); };
 
+  testProductOptOpenOk = test
+    (productOpt { req = { a = unit; }; opt = {}; open = true; })
+    { a = {}; rest1 = 12; rest2 = "foo"; } ok;
+  testProductOptOpenIgnoreRest = test
+    (productOpt { req = { a = unit; }; opt = { b = int; }; open = true; })
+    { a = 23; b = false; rest = "foo"; x = {}; y = 23; }
+    { a = err unit 23; b = err int false; };
+
 
   # -- Sums --
 
diff --git a/lib/types-simple.nix b/lib/types-simple.nix
index b4e160f67844..fadf6ed4e364 100644
--- a/lib/types-simple.nix
+++ b/lib/types-simple.nix
@@ -293,27 +293,38 @@ let
   #   { }
   #   { a = {}; }
   #   { a = {}; b = 23; }
-  productOpt = { req, opt }: mkBaseType {
+  # if a product is `open`, any fields that are not
+  # given a type in either `req` or `opt` will default
+  # to type `any` (that is they typecheck by default).
+  # productOpt { req = { a = int; }; opt = {}; open = true; }
+  #   { a = 23; }
+  #   { a = 42; b = "foo"; c = false; }
+  productOpt = { req, opt, open ? false }: mkBaseType {
     name = "product";
     description = "{ " +
       lib.concatStringsSep ", "
         (  lib.mapAttrsToList (n: t: "${n}: ${describe t}") req
-        ++ lib.mapAttrsToList (n: t: "[${n}: ${describe t}]") opt)
+        ++ lib.mapAttrsToList (n: t: "[${n}: ${describe t}]") opt
+        # TODO: maybe but this at the beginning: [ …,
+        # so that it’s easier to see that an attrset is open
+        ++ lib.optional open "…")
       + " }";
     check = v:
       let reqfs = builtins.attrNames req;
           optfs = builtins.attrNames opt;
           vfs   = builtins.attrNames v;
-      in builtins.isAttrs v &&
-      (if opt == {}
+      in lib.foldl lib.and (builtins.isAttrs v) [
       # if there’s only required fields, this is an optimization
-      then reqfs == vfs
-        # all fields have to exist in the value
+        (opt == {} && !open -> reqfs == vfs)
+        # all required fields have to exist in the value
         # reqfs - vfs
-      else lib.subtractLists vfs reqfs == []
-        # whithout req, only opt fields must be in the value
+        (lib.subtractLists vfs reqfs == [])
+        # whithout req, and if the product is not open
+        # only opt fields must be in the value
         # (vfs - reqfs) - otfs
-        && lib.subtractLists optfs (lib.subtractLists reqfs vfs) == []);
+        (!open -> [] == lib.subtractLists optfs
+                          (lib.subtractLists reqfs vfs))
+      ];
     variant = variants.product;
     extraFields = {
       inherit opt req;
