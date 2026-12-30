From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vacask: 0.3.4 -> 0.4
Date: Wed, 30 Dec 2026 18:30:17 +0000
Message-ID: <609526.patch.027f9a5a3be1@nixpkgs.nixlore.dev>
In-Reply-To: <609526@nixpkgs.nixlore.dev>
References: <609526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609526/commits/027f9a5a3be1609f9364e7444829d89e15553768
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/va/vacask/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
index 90052de2b282..6038cfbd37f7 100644
--- a/pkgs/by-name/va/vacask/package.nix
+++ b/pkgs/by-name/va/vacask/package.nix
@@ -14,6 +14,7 @@
 
   # run-time
   boost188,
+  fftw,
   openblasCompat,
   suitesparse,
   tomlplusplus,
@@ -60,7 +61,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vacask";
-  version = "0.3.4";
+  version = "0.4";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "arpadbuermen";
     repo = "VACASK";
     tag = "_${finalAttrs.version}";
-    hash = "sha256-lJLJr6nk3po2T7zzrFmTI+9iEjSYpSSS8haVO+3QDGE=";
+    hash = "sha256-nYEU6xQX40uCFSFDv3O7WwBts3AV9HZjsVSxFOYRlpw=";
   };
 
   postPatch = ''
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost188
+    fftw
     openblasCompat
     suitesparse
     tomlplusplus
@@ -111,15 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     pyEnv
   ];
 
-  disabledTests = [
-    # needs unmerged OpenVAF features (idt fix and OSDI 0.5 absdelay)
-    "test_behavop.sim"
-    "test_delay.sim"
-    "test_delayvar.sim"
-    "test_delayhb.sim"
-    "test_delayhbac.sim"
-  ];
-
   checkFlags = [
     # upstream skips these in CI
     "--label-exclude"
