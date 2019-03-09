From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] lib: resurrect `types.functionTo`
Date: Sat, 09 Mar 2019 14:42:03 +0000
Message-ID: <57123.patch.fbf0f8d2b24c@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/fbf0f8d2b24cbe8649b8f9d7ca462795b325268d
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4ff1ab5a56f1280d2de319ad4eb4b2796e07ed35.

This type was removed because it usually implies a bad design. However, since that
commit NixOS modules that can't live without it implemented several ugly ad-hoc
replacements for it while other modules that could make a good use of it
simply suffer. See the following commits.
---
 lib/types.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index b225119299da..139823620d70 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -356,6 +356,20 @@ rec {
       functor = (defaultFunctor name) // { wrapped = elemType; };
     };
 
+    # A function to something mergeable (i.e., to a monoid). You
+    # should use something else. This type is a last resort and should
+    # only be used when there is absolutely nothing else you can do.
+    # Most uses of this type imply bad design.
+    functionTo = elemType: mkOptionType {
+      name = "function that evaluates to a(n) ${elemType.name}";
+      check = isFunction;
+      merge = loc: defs:
+        fnArgs: elemType.merge loc (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs);
+      getSubOptions = elemType.getSubOptions;
+      getSubModules = elemType.getSubModules;
+      substSubModules = m: functionTo (elemType.substSubModules m);
+    };
+
     # A submodule (like typed attribute set). See NixOS manual.
     submodule = opts:
       let
