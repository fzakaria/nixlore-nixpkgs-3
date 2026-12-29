From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] opencl-cts: v2025-08-12-00 -> v2026-10-21-00
Date: Tue, 29 Dec 2026 20:23:44 +0000
Message-ID: <609091.patch.93faf7766d62@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/93faf7766d62d4b9c860744e0d3318063482a7ee
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: also fixed a unnecessary overide as both the /7 /10 tests for
rocmPackages that reference this pakcage succeed
---
 pkgs/by-name/op/opencl-cts/package.nix              |  4 ++--
 .../rocm-modules/10/clr/test-opencl-cts.nix         | 13 +------------
 2 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/opencl-cts/package.nix b/pkgs/by-name/op/opencl-cts/package.nix
index f60f6f2f683e..a1653ecb431f 100644
--- a/pkgs/by-name/op/opencl-cts/package.nix
+++ b/pkgs/by-name/op/opencl-cts/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-cts";
-  version = "2025-08-21-00";
+  version = "2026-10-21-00";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-CTS";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/VVT7Q45OvVivbZvULInXf78//Tb3EeV8zqbcDR2Pf4=";
+    hash = "sha256-wFsmS+PxQJMZxqKGUUU0ZatLH6WAv/h0zeovMUiTjtM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
index b78216b5c768..0ef9297adc88 100644
--- a/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
+++ b/pkgs/development/rocm-modules/10/clr/test-opencl-cts.nix
@@ -3,7 +3,6 @@
   makeImpureTest,
   opencl-cts,
   clr,
-  fetchFromGitHub,
 }:
 
 makeImpureTest {
@@ -17,17 +16,7 @@ makeImpureTest {
   ];
 
   nativeBuildInputs = [
-    opencl-cts.overrideAttrs
-    (old: rec {
-      version = "2026-10-21-00";
-
-      src = fetchFromGitHub {
-        owner = "KhronosGroup";
-        repo = "OpenCL-CTS";
-        rev = "v${version}";
-        hash = "sha256-wFsmS+PxQJMZxqKGUUU0ZatLH6WAv/h0zeovMUiTjtM=";
-      };
-    })
+    opencl-cts
   ];
   OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
 
