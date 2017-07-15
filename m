From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] port docs
Date: Sat, 15 Jul 2017 03:18:27 +0000
Message-ID: <27394.patch.5e93e6594285@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/5e93e65942854a43142b30e9c9fcfae674e8537c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix |  3 ++-
 lib/lists.nix   | 51 ++++++++++++++++++++++++++++++++++---------------
 2 files changed, 38 insertions(+), 16 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index e5f6e5397479..b531bf2d05ec 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -13,7 +13,8 @@ let
         type ? false
       }:
     let
-      exampleDocbook = lib.strings.concatMapStrings ({title, body}: ''
+      exampleDocbook = lib.strings.concatMapStrings ({title, body}:
+        ''
         <example>
           <title>${title}</title>
           <programlisting><![CDATA[${body}]]></programlisting>
diff --git a/lib/lists.nix b/lib/lists.nix
index ffe8640e7b77..f32e72a946fa 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -74,6 +74,7 @@ rec {
   };
   fold = foldr;
 
+
   docs.foldl = mkDoc {
     description = ''
       Left fold, like <literal>foldr</literal>, but from the left:
@@ -108,6 +109,7 @@ rec {
         else op (foldl' (n - 1)) (elemAt list n);
     in foldl' (length list - 1);
 
+
   docs.foldl' = mkDoc {
     description = ''
       Strict version of <literal>foldl</literal>.
@@ -119,28 +121,47 @@ rec {
   };
   foldl' = builtins.foldl' or foldl;
 
-  /* Map with index starting from 0
 
-     Example:
-       imap0 (i: v: "${v}-${toString i}") ["a" "b"]
-       => [ "a-0" "b-1" ]
-  */
+  docs.imap0 = mkDoc {
+    description = "Map with index starting from 0";
+
+    examples = [
+      { title = "";
+        body = ''
+         imap0 (i: v: "''${v}-''${toString i}") ["a" "b"]
+         => [ "a-0" "b-1" ]
+      '';
+      }
+    ];
+  };
   imap0 = f: list: genList (n: f n (elemAt list n)) (length list);
 
-  /* Map with index starting from 1
+  docs.imap1 = mkDoc {
+    description = "Map with index starting from 1";
 
-     Example:
-       imap1 (i: v: "${v}-${toString i}") ["a" "b"]
-       => [ "a-1" "b-2" ]
-  */
+    examples = [
+      { title = "";
+        body = ''
+         imap1 (i: v: "''${v}-''${toString i}") ["a" "b"]
+         => [ "a-1" "b-2" ]
+      '';
+      }
+    ];
+  };
   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
 
-  /* Map and concatenate the result.
+  docs.concatMap = mkDoc {
+    description = "Map and concatenate the result.";
 
-     Example:
-       concatMap (x: [x] ++ ["z"]) ["a" "b"]
-       => [ "a" "z" "b" "z" ]
-  */
+    examples = [
+      { title = "";
+        body = ''
+          concatMap (x: [x] ++ ["z"]) ["a" "b"]
+          => [ "a" "z" "b" "z" ]
+        '';
+      }
+    ];
+  };
   concatMap = f: list: concatLists (map f list);
 
   /* Flatten the argument into a single list; that is, nested lists are
