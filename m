From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] lib/types-simple: test whether restrict works transitively
Date: Sat, 17 Mar 2018 15:20:22 +0000
Message-ID: <37252.patch.c872eec0c745@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/c872eec0c745ed15b55a2e7e5196912150a20119
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/types-simple.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
index 8a46b2aafa67..390331b7654b 100644
--- a/lib/tests/types-simple.nix
+++ b/lib/tests/types-simple.nix
@@ -210,6 +210,16 @@ in lib.runTests ({
     + " ]";
   };
 
+  transitive = restrict {
+    description = "neither a nor b";
+    check = v: v != "b";
+    type = restrict {
+      description = "not a";
+      check = v: v != "a";
+      type = string;
+    };
+  };
+
 in {
   testRestrictEvenOk = test (list even)
     [ 2 4 128 42 ] ok;
@@ -238,6 +248,12 @@ in {
     [ [] [] [24] [] [] ]
     (err thirdElementIsListOf23 [ [] [] [24] [] [] ]);
 
+  testRestrictTransitiveOk = test transitive "c" ok;
+  testRestrictTransitiveA = test transitive "a"
+    (err transitive "a");
+  testRestrictTransitiveB = test transitive "b"
+    (err transitive "b");
+
   testRestrictIntBetweenOk = test (list (intBetween (-2) 3))
     [ (-2) (-1) 0 1 2 3 ] ok;
   testRestrictIntBetweenFoo = test (list (intBetween 0 0))
