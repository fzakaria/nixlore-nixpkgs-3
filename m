From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.stdlib: master depends on micromega-plugin
Date: Wed, 16 Dec 2026 14:42:38 +0000
Message-ID: <603224.patch.8ea4b3642ebc@nixpkgs.nixlore.dev>
In-Reply-To: <603224@nixpkgs.nixlore.dev>
References: <603224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603224/commits/8ea4b3642ebc034985e828dc15425d84f9f375ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3cd3d56a58d45e292e3d9ff84e1d5bdee10029aa)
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
