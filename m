From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] make-derivation: actually map over the allow references and requisites
Date: Fri, 28 Aug 2026 20:54:29 +0000
Message-ID: <557507.patch.3313e7f6a74b@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/3313e7f6a74b4f93e83b54687d4153f7bdf7743b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had been broken due to mapNullable not working as someone thought
it did - it just applies the function, it doesn't run `map`.
---
 pkgs/stdenv/generic/make-derivation.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index fb4929ee823d..8d701aa0c80f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -33,7 +33,6 @@ let
     isString
     listToAttrs
     mapAttrs
-    mapNullable
     optional
     optionalString
     optionals
@@ -217,11 +216,11 @@ let
       ${
         if attrs ? allowedReferences && attrs.allowedReferences != null then "allowedReferences" else null
       } =
-        unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
+        map unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
       ${
         if attrs ? allowedRequisites && attrs.allowedRequisites != null then "allowedRequisites" else null
       } =
-        unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
+        map unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
     };
 in
 config:
@@ -824,10 +823,20 @@ let
             map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;
           ${if !__structuredAttrs && attrs ? disallowedRequisites then "disallowedRequisites" else null} =
             map unsafeDerivationToUntrackedOutpath attrs.disallowedRequisites;
-          ${if !__structuredAttrs && attrs ? allowedReferences then "allowedReferences" else null} =
-            mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
-          ${if !__structuredAttrs && attrs ? allowedRequisites then "allowedRequisites" else null} =
-            mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
+          ${
+            if !__structuredAttrs && attrs ? allowedReferences && attrs.allowedReferences != null then
+              "allowedReferences"
+            else
+              null
+          } =
+            map unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
+          ${
+            if !__structuredAttrs && attrs ? allowedRequisites && attrs.allowedRequisites != null then
+              "allowedRequisites"
+            else
+              null
+          } =
+            map unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
           ${if __structuredAttrs then "outputChecks" else null} =
             let
               attrsOutputChecks = makeOutputChecks attrs;
