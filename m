From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/92] make-derivation: don't create null attributes instead of filtering them
Date: Fri, 28 Aug 2026 20:55:55 +0000
Message-ID: <557507.patch.3dfdaeeee9f6@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/3dfdaeeee9f6d7c1e6f003b7e295fd67652f08a5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index fca36652e467..fb4929ee823d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -19,7 +19,6 @@ let
     elem
     extendDerivation
     filter
-    filterAttrs
     foldl'
     getDev
     head
@@ -211,14 +210,18 @@ let
     # having to wait while nix builds a derivation that might not be used.
     # See also https://github.com/NixOS/nix/issues/4629
     {
-      ${if (attrs ? disallowedReferences) then "disallowedReferences" else null} =
+      ${if attrs ? disallowedReferences then "disallowedReferences" else null} =
         map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;
-      ${if (attrs ? disallowedRequisites) then "disallowedRequisites" else null} =
+      ${if attrs ? disallowedRequisites then "disallowedRequisites" else null} =
         map unsafeDerivationToUntrackedOutpath attrs.disallowedRequisites;
-      ${if (attrs ? allowedReferences) then "allowedReferences" else null} =
-        mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
-      ${if (attrs ? allowedRequisites) then "allowedRequisites" else null} =
-        mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
+      ${
+        if attrs ? allowedReferences && attrs.allowedReferences != null then "allowedReferences" else null
+      } =
+        unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
+      ${
+        if attrs ? allowedRequisites && attrs.allowedRequisites != null then "allowedRequisites" else null
+      } =
+        unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
     };
 in
 config:
@@ -828,9 +831,8 @@ let
           ${if __structuredAttrs then "outputChecks" else null} =
             let
               attrsOutputChecks = makeOutputChecks attrs;
-              attrsOutputChecksFiltered = filterAttrs (_: v: v != null) attrsOutputChecks;
             in
-            if !attrs ? outputChecks && (attrsOutputChecks == { } || attrsOutputChecksFiltered == { }) then
+            if !attrs ? outputChecks && attrsOutputChecks == { } then
               { }
             else
               listToAttrs (
@@ -839,7 +841,7 @@ let
                   value =
                     let
                       raw = zipAttrsWith (_: concatLists) [
-                        attrsOutputChecksFiltered
+                        attrsOutputChecks
                         (makeOutputChecks (attrs.outputChecks.${name} or { }))
                       ];
                     in
