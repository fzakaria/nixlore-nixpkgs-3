From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lib: Remove `makeExtensibleWithCustomName`
Date: Thu, 29 Nov 2018 06:14:19 +0000
Message-ID: <51213.patch.2debf569c6d4@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/2debf569c6d4120c409fbd021f12a53ef2307503
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no more custom names that need this. Normal `makeExtensible`
is fine.

This reverts commit e4cd45a30c92a19a240df835cdaf6da5f76ea9fc.
---
 lib/default.nix      | 2 +-
 lib/fixed-points.nix | 8 ++------
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 4c7173aec5e6..239a1c703307 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -63,7 +63,7 @@ let
       importJSON warn info nixpkgsVersion version mod compare
       splitByAndCompare functionArgs setFunctionArgs isFunction;
     inherit (fixedPoints) fix fix' extends composeExtensions
-      makeExtensible makeExtensibleWithCustomName;
+      makeExtensible;
     inherit (attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues catAttrs filterAttrs
       filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 7169c46fcbbc..9bc2f9b371c8 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -80,12 +80,8 @@ rec {
   #
   #     nix-repl> obj
   #     { __unfix__ = «lambda»; bar = "bar"; extend = «lambda»; foo = "foo + "; foobar = "foo + bar"; }
-  makeExtensible = makeExtensibleWithCustomName "extend";
-
-  # Same as `makeExtensible` but the name of the extending attribute is
-  # customized.
-  makeExtensibleWithCustomName = extenderName: rattrs:
+  makeExtensible = rattrs:
     fix' rattrs // {
-      ${extenderName} = f: makeExtensibleWithCustomName extenderName (extends f rattrs);
+      extend = f: makeExtensible (extends f rattrs);
    };
 }
