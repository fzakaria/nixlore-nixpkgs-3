From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lean4: 4.36.0 -> 4.37.0, leanPackages.*: update
Date: Thu, 12 Nov 2026 23:14:48 +0000
Message-ID: <587419.patch.07e2db1f033e@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/07e2db1f033e277774c249f7d8e8b9670afe1ac3
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231448.76ZFj2ucQYWNBVoZPbmHYPA9zxDVHnkR9up52d0YxBA@z>

---
 pkgs/by-name/le/lean4/package.nix              | 18 ++++++++++++------
 pkgs/development/lean-modules/Cli/default.nix  |  4 ++--
 .../lean-modules/LeanSearchClient/default.nix  |  6 +++---
 pkgs/development/lean-modules/Qq/default.nix   |  6 +++---
 .../development/lean-modules/aesop/default.nix |  6 +++---
 .../lean-modules/batteries/default.nix         |  6 +++---
 .../lean-modules/importGraph/default.nix       |  6 +++---
 .../lean-modules/mathlib/default.nix           |  4 ++--
 .../lean-modules/plausible/default.nix         |  6 +++---
 .../lean-modules/proofwidgets/default.nix      |  6 +++---
 10 files changed, 37 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 385e5bc2428e..24e0ed5bf189 100644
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
@@ -163,11 +163,17 @@ stdenv.mkDerivation (finalAttrs: {
     "lint.py"
 
     # Fails without network access
-    "elab/async_dns.lean"
+    "async/elab/async_dns.lean"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Fails on Darwin
-    "elab/async_systems_info.lean"
+    # These tests call `uv_os_setpriority`, which fails with `EPERM` in Darwin builds
+    "async/elab/async_systems_info.lean"
+    "async/elab/uv_priority_edge_cases.lean"
+
+    # Fails mysteriously, and only on Darwin. Possibly because of differences between
+    # GNU cat and BSD cat:
+    # `cat: -: input file is output file`
+    "elab/closedStdio.lean"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/lean-modules/Cli/default.nix b/pkgs/development/lean-modules/Cli/default.nix
index addf0696a96c..143cd8f13640 100644
--- a/pkgs/development/lean-modules/Cli/default.nix
+++ b/pkgs/development/lean-modules/Cli/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-cli";
   # nixpkgs-update: no auto update
-  version = "4.36.0";
+  version = "4.37.0";
 
   src = fetchFromGitHub {
     owner = "leanprover";
     repo = "lean4-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xXLnVWP8/6iGa1E4Zen/VI//yTAvzA5cqWgmPuvqe+Y=";
+    hash = "sha256-NnTgSgU7C+gkxDGiA6i02Qr3KIZEznrGpmdBaw781Gk=";
   };
 
   leanPackageName = "Cli";
diff --git a/pkgs/development/lean-modules/LeanSearchClient/default.nix b/pkgs/development/lean-modules/LeanSearchClient/default.nix
index fe94663df190..f0a0b64c88b6 100644
--- a/pkgs/development/lean-modules/LeanSearchClient/default.nix
+++ b/pkgs/development/lean-modules/LeanSearchClient/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-LeanSearchClient";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "LeanSearchClient";
-    rev = "4fb58e749ef3fc0395fe274f6cab70c2ea85f1c9";
-    hash = "sha256-ubo1aO48YAkqnj5unV/ioxtQzUoAQsCkRwCrpnfWxNw=";
+    rev = "bb1df0f7eae8bd95584b37b5f6bd33c6440d2e3c";
+    hash = "sha256-vh/AnWZ/oSwj7BMdLFaRH02NtaLLwSu7Zmg91uST8aM=";
   };
 
   leanPackageName = "LeanSearchClient";
diff --git a/pkgs/development/lean-modules/Qq/default.nix b/pkgs/development/lean-modules/Qq/default.nix
index 81392468a687..1cc61d4b2fbf 100644
--- a/pkgs/development/lean-modules/Qq/default.nix
+++ b/pkgs/development/lean-modules/Qq/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-Qq";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "quote4";
-    rev = "ff055a2fcc835935e0ae607339b455a5f5896b4b";
-    hash = "sha256-MiTFGuLXQ9boUPtOCrFR/xpT77RlgC1uIeYXweFrCc0=";
+    rev = "18f91fdfbd847b5caa9f53cab0431d61a070bb7e";
+    hash = "sha256-IphClrQZNOjCAUijNerLwEh+Rlvu7c0rR9dx5sNi8o4=";
   };
 
   leanPackageName = "Qq";
diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
index 0dba3cb272d9..7fbded44388e 100644
--- a/pkgs/development/lean-modules/aesop/default.nix
+++ b/pkgs/development/lean-modules/aesop/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-aesop";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "aesop";
-    rev = "66ff77cf0c4c898799e4b94d14db55f7a02d0c5a";
-    hash = "sha256-OU4rVvG7AzmhKco8hICBeOiec8I0VNHZnViIORNw/64=";
+    rev = "ca855b22e68cfea2e5c1c10cc7df40ed293e1cc2";
+    hash = "sha256-YqqSmoLdkw6KVgauWirXLRJCtMhkrxKs0pWUeWHVaC8=";
   };
 
   leanPackageName = "aesop";
diff --git a/pkgs/development/lean-modules/batteries/default.nix b/pkgs/development/lean-modules/batteries/default.nix
index cd8481001efc..54f6b285c50c 100644
--- a/pkgs/development/lean-modules/batteries/default.nix
+++ b/pkgs/development/lean-modules/batteries/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-batteries";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "batteries";
-    rev = "b4b25a3886a16daacaf6615c2eea7170a6e8f458";
-    hash = "sha256-Czw3jHwhL81zQl4r6Dd3o6no2BzDKSHahzEr7TjMMYo=";
+    rev = "18769424d1fbdc9c879be31a1c59d2f3aa5622b1";
+    hash = "sha256-RcvfaoaxNUn7035cHFZoydut+fl83Lu8GOi8XIpcieY=";
   };
 
   leanPackageName = "batteries";
diff --git a/pkgs/development/lean-modules/importGraph/default.nix b/pkgs/development/lean-modules/importGraph/default.nix
index 9148340a5c9e..0f09d5b1f430 100644
--- a/pkgs/development/lean-modules/importGraph/default.nix
+++ b/pkgs/development/lean-modules/importGraph/default.nix
@@ -8,13 +8,13 @@
 buildLakePackage {
   pname = "lean4-importGraph";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "import-graph";
-    rev = "8370c640afcd1cc3fb1cb9bf1560cc66eafee5e0";
-    hash = "sha256-4Wb7qnIbs1OJ1yI5km3kNKFXfVfWPwDP+H/UmaOFzto=";
+    rev = "f0ec96a5dd1e6b3bc30b24b8d4a8654f44400fb4";
+    hash = "sha256-5meSf2/s6uxGR4ASeKugiqrELxJg3JWZiOpqpmiL4QU=";
   };
 
   leanPackageName = "importGraph";
diff --git a/pkgs/development/lean-modules/mathlib/default.nix b/pkgs/development/lean-modules/mathlib/default.nix
index ed72619d4ead..da7caa20656b 100644
--- a/pkgs/development/lean-modules/mathlib/default.nix
+++ b/pkgs/development/lean-modules/mathlib/default.nix
@@ -21,13 +21,13 @@ let
   mathlib__archive = buildLakePackage (finalAttrs: {
     pname = "lean4-mathlib";
     # nixpkgs-update: no auto update
-    version = "4.36.0";
+    version = "4.37.0";
 
     src = fetchFromGitHub {
       owner = "leanprover-community";
       repo = "mathlib4";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-t46meINvDzXsgZehrFNrjvxXuM+G/YC9/gVe5IMPjik=";
+      hash = "sha256-Uac1JgNFKLrFAocnoko1Ci+kc5838ajbY/LwK3jQdmA=";
     };
 
     leanPackageName = "mathlib";
diff --git a/pkgs/development/lean-modules/plausible/default.nix b/pkgs/development/lean-modules/plausible/default.nix
index e3932cdd506c..ff8a847b00c7 100644
--- a/pkgs/development/lean-modules/plausible/default.nix
+++ b/pkgs/development/lean-modules/plausible/default.nix
@@ -7,13 +7,13 @@
 buildLakePackage {
   pname = "lean4-plausible";
   # nixpkgs-update: no auto update
-  version = "4.36.0-unstable-2026-11-16";
+  version = "4.37.0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "plausible";
-    rev = "054b228ce0ac61d767c6e71ba73a24728f191b72";
-    hash = "sha256-YMDN+GQ8Smv3NuEt73ihj/k/M9jxuZf5A9RoMZMa8yI=";
+    rev = "a8bf4891aaf66ddc65658bd750547a9bf92d24e9";
+    hash = "sha256-DHorlYSWyizvqKbUWr3PNp71u/TvGlAVQd9cCv6OdjU=";
   };
 
   leanPackageName = "plausible";
diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
index b19d2cc09748..967cef5fcebd 100644
--- a/pkgs/development/lean-modules/proofwidgets/default.nix
+++ b/pkgs/development/lean-modules/proofwidgets/default.nix
@@ -10,13 +10,13 @@
 buildLakePackage (finalAttrs: {
   pname = "lean4-proofwidgets";
   # nixpkgs-update: no auto update
-  version = "0.0.120-unstable-2026-11-16";
+  version = "0.0.123-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
     repo = "ProofWidgets4";
-    rev = "2f0f3520daeac2d9310ff25b7a877a0e5cdaa203";
-    hash = "sha256-+BPCDJTZwPz+8p6mKy0c+W2QUErgGQF2RmQxcimxFCs=";
+    rev = "b73b2425e20b658d63cd5ae2ed30be6348834470";
+    hash = "sha256-HMx4RWZ6Vr9Y6/MEdY9H3Ze5s3dNsnjTRXegvKssSRw=";
   };
 
   leanPackageName = "proofwidgets";
