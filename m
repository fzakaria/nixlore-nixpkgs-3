From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] types.functionTo: Use mergeDefinitions on the function return
Date: Wed, 07 May 2014 22:07:17 +0000
Message-ID: <2563.patch.fa8978a46334@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563/commits/fa8978a46334b4387de400170ddebcffa7fd9b15
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This symplifies typechecking and allows properties to be used inside the
function body. It also makes possible checking the type of the result.
---
 lib/types.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 8267fea74bb4..13a09d216fde 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -150,10 +150,7 @@ in rec {
         attrOnly = attrsOf elemType;
       in mkOptionType {
         name = "list or attribute set of ${elemType.name}s";
-        check = x:
-          if isList x       then listOnly.check x
-          else if isAttrs x then attrOnly.check x
-          else false;
+        check = x: isList x || isAttrs x;
         merge = loc: defs: attrOnly.merge loc (imap convertIfList defs);
         getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name?>"]);
       };
@@ -180,7 +177,14 @@ in rec {
       name = "function that evaluates to a(n) ${elemType.name}";
       check = isFunction;
       merge = loc: defs:
-        fnArgs: elemType.merge loc (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs);
+        fnArgs: let
+          inherit (mergeDefinitions loc elemType
+            (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)
+          ) defsFinal mergedValue;
+        in if defsFinal == [] then
+          throw "The option `${showOption loc}' is defined as a function that doesn't return any value (using mkIf or mkMerge), in ${showFiles (getFiles defs)}"
+        else
+          mergedValue;
       getSubOptions = elemType.getSubOptions;
     };
 
