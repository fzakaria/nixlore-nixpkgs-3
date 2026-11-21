From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] rocqPackages.stdlib: master depends on micromega-plugin
Date: Sat, 21 Nov 2026 12:32:42 +0000
Message-ID: <591265.patch.3cd3d56a58d4@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3cd3d56a58d45e292e3d9ff84e1d5bdee10029aa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/stdlib/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/stdlib/default.nix b/pkgs/development/rocq-modules/stdlib/default.nix
index 7e97327c69a4..8406ab7d9fc3 100644
--- a/pkgs/development/rocq-modules/stdlib/default.nix
+++ b/pkgs/development/rocq-modules/stdlib/default.nix
@@ -2,6 +2,7 @@
   rocq-core,
   mkRocqDerivation,
   lib,
+  micromega-plugin ? null,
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
@@ -57,5 +60,13 @@ let
         '';
       }
   );
+  patched-derivation2 = patched-derivation1.overrideAttrs (
+    o:
+    lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGt "9.2.0" o.version))
+      {
+        propagatedBuildInputs =
+          o.propagatedBuildInputs ++ lib.optional (micromega-plugin != null) micromega-plugin;
+      }
+  );
 in
-patched-derivation
+patched-derivation2
