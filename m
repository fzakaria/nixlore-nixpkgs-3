From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.generators: use balanced recursiveUpdate in toGitINI
Date: Thu, 24 Dec 2026 11:52:01 +0000
Message-ID: <606876.patch.24f9a11c4e74@nixpkgs.nixlore.dev>
In-Reply-To: <606876@nixpkgs.nixlore.dev>
References: <606876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606876/commits/24f9a11c4e7409a2db7413c4fe7dd66e3c971c95
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/generators.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 6471a6a4e7f2..33953a96de93 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -33,10 +33,10 @@ let
     concatStringsSep
     const
     elem
+    elemAt
     escape
     filter
     flatten
-    foldl
     functionArgs # Note: not the builtin; considers `__functor` in attrsets.
     gvariant
     hasInfix
@@ -446,9 +446,25 @@ rec {
           namesToRewrite = filter (
             name: isAttrs attrs.${name} && any isNonDrvAttrs (attrValues attrs.${name})
           ) (attrNames attrs);
-          attrsToRewrite = genAttrs namesToRewrite (name: attrs.${name});
         in
-        foldl recursiveUpdate (removeAttrs attrs namesToRewrite) (recurse [ ] attrsToRewrite);
+        if namesToRewrite == [ ] then
+          attrs
+        else
+          let
+            attrsToRewrite = genAttrs namesToRewrite (name: attrs.${name});
+            rewrittenList = recurse [ ] attrsToRewrite;
+            mergeTree =
+              start: end:
+              if end - start == 1 then
+                elemAt rewrittenList start
+              else
+                let
+                  mid = (start + end) / 2;
+                in
+                recursiveUpdate (mergeTree start mid) (mergeTree mid end);
+            base = removeAttrs attrs namesToRewrite;
+          in
+          if rewrittenList == [ ] then base else recursiveUpdate base (mergeTree 0 (length rewrittenList));
 
       toINI_ = toINI { inherit mkKeyValue mkSectionName; };
     in
