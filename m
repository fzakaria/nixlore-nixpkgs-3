From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] lib/types-simple: add path scalar type
Date: Sat, 17 Mar 2018 15:20:21 +0000
Message-ID: <37252.patch.99ce0d4cbb9b@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/99ce0d4cbb9be5b12f60b99b67162e44e3766747
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/types-simple.nix |  3 +++
 lib/types-simple.nix       | 13 +++++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
index a672c14656c0..8a46b2aafa67 100644
--- a/lib/tests/types-simple.nix
+++ b/lib/tests/types-simple.nix
@@ -51,6 +51,9 @@ in lib.runTests ({
   testStringOk = test string "foo" ok;
   testStringFoo = test string false (err string false);
 
+  testPathOk = test path /. ok;
+  testPathFoo = test path "/nope" (err path "/nope");
+
   testIntOk = test int 42 ok;
   testIntFoo = test int {} (err int {});
 
diff --git a/lib/types-simple.nix b/lib/types-simple.nix
index bdecf0465c98..68a07745aaaa 100644
--- a/lib/types-simple.nix
+++ b/lib/types-simple.nix
@@ -225,6 +225,15 @@ let
     check = builtins.isString;
   };
 
+  # a nix path
+  path = mkScalar {
+    name = "path";
+    description = "path";
+    # there is no `isPath` predicate,
+    # but `typeOf` exists since 1.6.1
+    check = v: builtins.typeOf v == "path";
+  };
+
   # a signed nix integer
   int = mkScalar {
     name = "int";
@@ -330,7 +339,7 @@ let
       ];
     variant = variants.product;
     extraFields = {
-      inherit opt req;
+        inherit opt req open;
     };
   };
 
@@ -448,7 +457,7 @@ in {
   Type = { inherit variants fmap cata; };
   # Constructor functions for types.
   # Their internal structure/fields are an *implementation detail*.
-  inherit void any unit bool string int float
+  inherit void any unit bool string path int float
           list attrs product productOpt sum union
           restrict;
   # Type checking.
