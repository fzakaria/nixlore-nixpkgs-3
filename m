From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/67] rocmPackages_10.rocprofiler: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:09 +0000
Message-ID: <598757.patch.43ef5f48f133@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/43ef5f48f13368f281821bb89dc17a17acd2fd04
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130509.9YSoEQqS67NITAOnyohdp7mO6SyJN3d6JrvRNI2xl78@z>

---
 pkgs/development/rocm-modules/10/default.nix             | 6 +++---
 pkgs/development/rocm-modules/10/rocprofiler/default.nix | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index d02868e913d1..c071c280c281 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -93,9 +93,9 @@ let
       ## hsakmt was merged into rocm-runtime
       #hsakmt = self.rocm-runtime;
 
-      #rocprofiler = self.callPackage ./rocprofiler {
-      #  inherit (llvm) clang;
-      #};
+      rocprofiler = self.callPackage ./rocprofiler {
+        inherit (llvm) clang;
+      };
       #rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
 
       #rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
diff --git a/pkgs/development/rocm-modules/10/rocprofiler/default.nix b/pkgs/development/rocm-modules/10/rocprofiler/default.nix
index 02500210e2d2..ecdb87c71139 100644
--- a/pkgs/development/rocm-modules/10/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprofiler/default.nix
@@ -43,19 +43,19 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocprofiler";
-  version = "7.2.4";
+  pname = "rocprofiler${clr.gpuArchSuffix}";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprofiler"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-Wo0pymD8LsrdczdIUEEVe5x2Id//KIFkh40kliAQgWo=";
+    hash = "sha256-c2Z5D9cnTEJuJoZvp8z3iMjTVhtXyAAt6lKZfRSX+iA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler";
 
