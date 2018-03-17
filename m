From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] lib/types-simple: assert `req` and `opt` are disjunct
Date: Sat, 17 Mar 2018 15:20:19 +0000
Message-ID: <37252.patch.f3bca07b4ac9@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/f3bca07b4ac979206d5c44ca0e73b193518af22a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When defining a `productOpt` type, `req` and `opt` must not contain the same
fields, otherwise the type checking behaviour is undefined.
---
 lib/types-simple.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/lib/types-simple.nix b/lib/types-simple.nix
index fadf6ed4e364..bdecf0465c98 100644
--- a/lib/types-simple.nix
+++ b/lib/types-simple.nix
@@ -299,7 +299,12 @@ let
   # productOpt { req = { a = int; }; opt = {}; open = true; }
   #   { a = 23; }
   #   { a = 42; b = "foo"; c = false; }
-  productOpt = { req, opt, open ? false }: mkBaseType {
+  productOpt = { req, opt, open ? false }:
+    let reqfs = builtins.attrNames req;
+        optfs = builtins.attrNames opt; in
+    # opt and rec fields must not contain the same fields
+    assert (lib.intersectLists reqfs optfs == []);
+    mkBaseType {
     name = "product";
     description = "{ " +
       lib.concatStringsSep ", "
@@ -310,10 +315,8 @@ let
         ++ lib.optional open "…")
       + " }";
     check = v:
-      let reqfs = builtins.attrNames req;
-          optfs = builtins.attrNames opt;
-          vfs   = builtins.attrNames v;
-      in lib.foldl lib.and (builtins.isAttrs v) [
+        let vfs = builtins.attrNames v; in
+        lib.foldl lib.and (builtins.isAttrs v) [
       # if there’s only required fields, this is an optimization
         (opt == {} && !open -> reqfs == vfs)
         # all required fields have to exist in the value
