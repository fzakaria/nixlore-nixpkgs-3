From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] lean4: 4.36.0 -> 4.37.0, leanPackages.*: update [WIP]
Date: Sun, 22 Nov 2026 17:56:18 +0000
Message-ID: <591796.patch.8cb92c10cb43@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/8cb92c10cb434738e07068c8198481a31981f09f
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix                      | 10 +++++-----
 pkgs/development/lean-modules/Cli/default.nix          |  4 ++--
 .../lean-modules/LeanSearchClient/default.nix          |  6 +++---
 pkgs/development/lean-modules/Qq/default.nix           |  6 +++---
 pkgs/development/lean-modules/aesop/default.nix        |  6 +++---
 pkgs/development/lean-modules/batteries/default.nix    |  6 +++---
 pkgs/development/lean-modules/importGraph/default.nix  |  6 +++---
 pkgs/development/lean-modules/mathlib/default.nix      |  4 ++--
 pkgs/development/lean-modules/plausible/default.nix    |  6 +++---
 pkgs/development/lean-modules/proofwidgets/default.nix |  6 +++---
 10 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 385e5bc2428e..ef021b17987c 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -9,7 +9,7 @@
   which,
   gmp,
   cadical,
-  cadical' ? cadical.override { version = "2.1.3"; },
+  cadical' ? cadical.override { version = "3.0.1"; },
   leangz,
   makeWrapper,
   openssl,
@@ -39,7 +39,7 @@ assert lib.elem leanStage [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lean4";
-  version = "4.36.0";
+  version = "4.37.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "leanprover";
     repo = "lean4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9SOI50OuqCknfsJGGpIyzaDRDGADqsJza+5iWbeFmzc=";
+    hash = "sha256-0UKMPAP99gZQDj59AfsmCFt9a/kgy7uNwVWmkY2ExLs=";
   };
 
   patches = [
@@ -163,11 +163,11 @@ stdenv.mkDerivation (finalAttrs: {
     "lint.py"
 
     # Fails without network access
-    "elab/async_dns.lean"
+    "async/elab/async_dns.lean"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fails on Darwin
-    "elab/async_systems_info.lean"
+    "async/elab/async_systems_info.lean"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/lean-modules/Cli/default.nix b/pkgs/development/lean-modules/Cli/default.nix
index addf0696a96c..f52a0142319e 100644
--- a/pkgs/development/lean-modules/Cli/default.nix
+++ b/pkgs/development/lean-modules/Cli/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-cli";
   # nixpkgs-update: no auto update
-  version = "4.36.0";
+  version = "4.37.0-rc2";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xXLnVWP8/6iGa1E4Zen/VI//yTAvzA5cqWgmPuvqe+Y=";
+    hash = "sha256-3d+m9SU5d4CkuGG7/C4L39MsYjchHbAvi2fcyVQoV6o=";
   };
 
   leanPackageName = "Cli";
diff --git a/pkgs/development/lean-modules/LeanSearchClient/default.nix b/pkgs/development/lean-modules/LeanSearchClient/default.nix
index fe94663df190..2de71959cca4 100644
--- a/pkgs/development/lean-modules/LeanSearchClient/default.nix
+++ b/pkgs/development/lean-modules/LeanSearchClient/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-LeanSearchClient";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-rc2-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "LeanSearchClient";
-    rev = "4fb58e749ef3fc0395fe274f6cab70c2ea85f1c9";
-    hash = "sha256-ubo1aO48YAkqnj5unV/ioxtQzUoAQsCkRwCrpnfWxNw=";
+    rev = "ea7f49dfb79d83c4be55752d361cac9a90586fb4";
+    hash = "sha256-CyA17ETI2WI0brllAF6SxR7ZvSnmbL+MrYXgqOBPFXc=";
   };
 
   leanPackageName = "LeanSearchClient";
diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
index 81392468a687..da11fef4e5f7 100644
--- a/pkgs/development/lean-modules/Qq/default.nix
+++ b/pkgs/development/lean-modules/Qq/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-Qq";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-rc2-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "quote4";
-    rev = "ff055a2fcc835935e0ae607339b455a5f5896b4b";
-    hash = "sha256-MiTFGuLXQ9boUPtOCrFR/xpT77RlgC1uIeYXweFrCc0=";
+    rev = "7a1919c71246628c549c802b971212a21af77eb3";
+    hash = "sha256-OdFXrfSwhMinyyLcTAIc880xTVpnD97EoYaK5EYTnYM=";
   };
 
   leanPackageName = "Qq";
diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
index 0dba3cb272d9..6b6348c9cde5 100644
--- a/pkgs/development/lean-modules/aesop/default.nix
+++ b/pkgs/development/lean-modules/aesop/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-aesop";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-rc2-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "aesop";
-    rev = "66ff77cf0c4c898799e4b94d14db55f7a02d0c5a";
-    hash = "sha256-OU4rVvG7AzmhKco8hICBeOiec8I0VNHZnViIORNw/64=";
+    rev = "b6c08e4ab3d2e53692e6ff1d59c05756b30633a7";
+    hash = "sha256-+5V58CF+r6SyI7X2vmcedDFD0yz248oB3xnvhigTTpc=";
   };
 
   leanPackageName = "aesop";
diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
index cd8481001efc..7254635ced60 100644
--- a/pkgs/development/lean-modules/batteries/default.nix
+++ b/pkgs/development/lean-modules/batteries/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-batteries";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-rc2-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "batteries";
-    rev = "b4b25a3886a16daacaf6615c2eea7170a6e8f458";
-    hash = "sha256-Czw3jHwhL81zQl4r6Dd3o6no2BzDKSHahzEr7TjMMYo=";
+    rev = "e8e5cbcdeaa844fd93d3b5cab6b64b05f16d633b";
+    hash = "sha256-HUnCNCSzJqGYhn7y/BXqwjYy+t9XvBnyT0pYEVXBq1Y=";
   };
 
   leanPackageName = "batteries";
diff --git a/pkgs/development/lean-modules/importGraph/default.nix b/pkgs/development/lean-modules/importGraph/default.nix
index 9148340a5c9e..5ca255c9c14a 100644
--- a/pkgs/development/lean-modules/importGraph/default.nix
+++ b/pkgs/development/lean-modules/importGraph/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-importGraph";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-rc2-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "import-graph";
-    rev = "8370c640afcd1cc3fb1cb9bf1560cc66eafee5e0";
-    hash = "sha256-4Wb7qnIbs1OJ1yI5km3kNKFXfVfWPwDP+H/UmaOFzto=";
+    rev = "8ed31b1765ebc5b43f2076e6c166c578db04cc12";
+    hash = "sha256-fNCvjt5ItrJVY8ej6M+lORVrrHLuQn4dJUvacv/1sM0=";
   };
 
   leanPackageName = "importGraph";
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index ed72619d4ead..f8ff49fcf04b 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -21,13 +21,13 @@ let
   mathlib__archive = buildLakePackage (finalAttrs: {
     pname = "lean4-mathlib";
     # nixpkgs-update: no auto update
-    version = "4.36.0";
+    version = "4.37.0-rc2";
 
     src = fetchFromGitHub {
       owner = "leanprover-community";
       repo = "mathlib4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-t46meINvDzXsgZehrFNrjvxXuM+G/YC9/gVe5IMPjik=";
+      hash = "sha256-jy7UYlBthYif4nq0e7aFQs1zyVTk4Gg2aj/s3MhRKY4=";
     };
 
     leanPackageName = "mathlib";
diff --git a/pkgs/development/lean-modules/plausible/default.nix b/pkgs/development/lean-modules/plausible/default.nix
index e3932cdd506c..a6b3f891c702 100644
--- a/pkgs/development/lean-modules/plausible/default.nix
+++ b/pkgs/development/lean-modules/plausible/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-plausible";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-rc2-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "plausible";
-    rev = "054b228ce0ac61d767c6e71ba73a24728f191b72";
-    hash = "sha256-YMDN+GQ8Smv3NuEt73ihj/k/M9jxuZf5A9RoMZMa8yI=";
+    rev = "10a034bc597af9a00d9a375e525ec4a2cc927a07";
+    hash = "sha256-qMAHAncZGRj5PNEah4C506ntoZk3qC4kpSVSGaaY+oo=";
   };
 
   leanPackageName = "plausible";
diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
index b19d2cc09748..10fbe9ce0826 100644
--- a/pkgs/development/lean-modules/proofwidgets/default.nix
+++ b/pkgs/development/lean-modules/proofwidgets/default.nix
@@ -10,13 +10,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-proofwidgets";
   # nixpkgs-update: no auto update
-  version = "0.0.120-unstable-2026-11-16";
+  version = "0.0.122-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "ProofWidgets4";
-    rev = "2f0f3520daeac2d9310ff25b7a877a0e5cdaa203";
-    hash = "sha256-+BPCDJTZwPz+8p6mKy0c+W2QUErgGQF2RmQxcimxFCs=";
+    rev = "5ba14dbfd751c6cabd0e00ec7e483dbb058a4d1a";
+    hash = "sha256-lt5DOelrP5fDqHWB9uFEjcnLjI9kCl6VQW7fewoyGRI=";
   };
 
   leanPackageName = "proofwidgets";
