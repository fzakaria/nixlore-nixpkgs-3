From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] pkgs/python/mk-python-derivation: avoid pos variable until necessary
Date: Tue, 24 Nov 2026 19:50:37 +0000
Message-ID: <592689.patch.c27bf480faed@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/c27bf480faed468b034415879d2a5744cd7c647a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c457e0e8c3c5..6a3048c13c8b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -276,18 +276,20 @@ lib.extendMkDerivation {
 
     let
       getFinalPassthru =
-        let
-          pos = unsafeGetAttrPos "passthru" finalAttrs;
-        in
         attrName:
-        finalAttrs.passthru.${attrName} or (throw (
-          ''
-            ${finalAttrs.name}: passthru.${attrName} missing after overrideAttrs overriding.
-          ''
-          + optionalString (pos != null) ''
-            Last overridden at ${pos.file}:${toString pos.line}
-          ''
-        ));
+        finalAttrs.passthru.${attrName} or (
+          let
+            pos = unsafeGetAttrPos "passthru" finalAttrs;
+          in
+          throw (
+            ''
+              ${finalAttrs.name}: passthru.${attrName} missing after overrideAttrs overriding.
+            ''
+            + optionalString (pos != null) ''
+              Last overridden at ${pos.file}:${toString pos.line}
+            ''
+          )
+        );
 
       format' =
         assert (getFinalPassthru "pyproject" != null) -> (format == null);
