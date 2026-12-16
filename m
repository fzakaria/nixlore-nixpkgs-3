From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.stdlib: master depends on micromega-plugin
Date: Wed, 16 Dec 2026 10:07:12 +0000
Message-ID: <603131.patch.1498e15ca519@nixpkgs.nixlore.dev>
In-Reply-To: <603131@nixpkgs.nixlore.dev>
References: <603131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603131/commits/1498e15ca5195607733f51b84c0eacc9509a84f2
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/stdlib/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/stdlib/default.nix b/pkgs/development/rocq-modules/stdlib/default.nix
index 7e97327c69a4..d6e4df156561 100644
--- a/pkgs/development/rocq-modules/stdlib/default.nix
+++ b/pkgs/development/rocq-modules/stdlib/default.nix
@@ -2,6 +2,7 @@
   rocq-core,
   mkRocqDerivation,
   lib,
+  micromega-plugin,
   version ? null,
 }:
 
@@ -32,6 +33,8 @@ let
 
     mlPlugin = true;
 
+    propagatedBuildInputs = [ ];
+
     meta = {
       description = "Rocq Proof Assistant -- Standard Library";
       license = lib.licenses.lgpl21Only;
@@ -39,7 +42,7 @@ let
 
   };
   # the < 9.0 above is artificial as stdlib was included in Coq before
-  patched-derivation = derivation.overrideAttrs (
+  patched-derivation1 = derivation.overrideAttrs (
     o:
     lib.optionalAttrs
       (rocq-core.rocq-version != "dev" && lib.versions.isLe "8.20" rocq-core.rocq-version)
@@ -57,5 +60,12 @@ let
         '';
       }
   );
+  patched-derivation2 = patched-derivation1.overrideAttrs (
+    o:
+    lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGt "9.2.0" o.version))
+      {
+        propagatedBuildInputs = o.propagatedBuildInputs ++ [ micromega-plugin ];
+      }
+  );
 in
-patched-derivation
+patched-derivation2
