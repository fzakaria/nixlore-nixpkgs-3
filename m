From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] lean4: 4.37.0 -> 4.37.1, leanPackages.*: update
Date: Thu, 12 Nov 2026 23:14:49 +0000
Message-ID: <587419.patch.67d0f2afb9cc@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/67d0f2afb9ccc6780bb52a4c80872775477becc7
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix                 | 4 ++--
 pkgs/development/lean-modules/mathlib/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 24e0ed5bf189..628dae4cde45 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -39,7 +39,7 @@ assert lib.elem leanStage [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.37.0";
+  version = "4.37.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0UKMPAP99gZQDj59AfsmCFt9a/kgy7uNwVWmkY2ExLs=";
+    hash = "sha256-hQrGbXoGd6/j2taKTGeY3XQ+clK5YFHYPHoQhDgBZms=";
   };
 
   patches = [
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index da7caa20656b..ddd9c6b26806 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -21,13 +21,13 @@ let
   mathlib__archive = buildLakePackage (finalAttrs: {
     pname = "lean4-mathlib";
     # nixpkgs-update: no auto update
-    version = "4.37.0";
+    version = "4.37.1";
 
     src = fetchFromGitHub {
       owner = "leanprover-community";
       repo = "mathlib4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-Uac1JgNFKLrFAocnoko1Ci+kc5838ajbY/LwK3jQdmA=";
+      hash = "sha256-6bvPrW7/U0eQlldkKh0hPyxIvKmQIEAE2VuZfFfifS0=";
     };
 
     leanPackageName = "mathlib";
