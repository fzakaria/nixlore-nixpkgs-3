From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Wed, 19 Oct 2016 00:39:39 +0000
Message-ID: <19670.patch.583d99c207a8@nixpkgs.nixlore.dev>
In-Reply-To: <19670@nixpkgs.nixlore.dev>
References: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670/commits/583d99c207a83f411a8fa65fa520848f8715969d
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the usage of loeOf more uniform because it automatically
wraps single elements inside a list so it always returns a list.

The user no longer has to check if a single element or a list with one
element was passed.

This also allows merging multiple definitions when they are not lists:
file1: option = "a";
file2: option = [ "b" ];
results in: option = [ "a" "b" ];
---
 lib/types.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 991fa0e5c291..395a17f2958f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -179,16 +179,21 @@ rec {
       name = "element or list of ${elemType.name}s";
       check = x: isList x || elemType.check x;
       merge = loc: defs:
-        let
-          defs' = filterOverrides defs;
-          res = (head defs').value;
-        in
-        if isList res then concatLists (getValues defs')
-        else if lessThan 1 (length defs') then
-          throw "The option `${showOption loc}' is defined multiple times, in ${showFiles (getFiles defs)}."
-        else if !isString res then
-          throw "The option `${showOption loc}' does not have a string value, in ${showFiles (getFiles defs)}."
-        else res;
+        map (x: x.value) (filter (x: x ? value) (concatLists (imap (n: def:
+          if isList def.value then
+            imap (m: def':
+              (mergeDefinitions
+                (loc ++ ["[definition ${toString n}-entry ${toString m}]"])
+                elemType
+                [{ inherit (def) file; value = def'; }]
+              ).optionalValue
+            ) def.value
+          else
+            singleton (mergeDefinitions loc elemType [ def ]).optionalValue
+        ) defs)));
+      getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["*"]);
+      getSubModules = elemType.getSubModules;
+      substSubModules = m: loeOf (elemType.substSubModules m);
     };
 
     uniq = elemType: mkOptionType {
