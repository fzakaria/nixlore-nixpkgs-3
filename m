From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocm-core: modernize
Date: Fri, 09 Oct 2026 05:00:29 +0000
Message-ID: <571991.patch.60c9464b17ec@nixpkgs.nixlore.dev>
In-Reply-To: <571991@nixpkgs.nixlore.dev>
References: <571991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571991/commits/60c9464b17ecb259c0e4e9bca43df1b23f0d128c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../rocm-modules/10/rocm-cmake/default.nix         | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
index dac12d5d0fcc..254cfda0597e 100644
--- a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rocmUpdateScript,
+  testers,
   rocm-core,
   cmake,
 }:
@@ -18,15 +19,26 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gY6jzIIN1pSXGbCMN6y35Q/VJgbIqWDRjD8aI/fc1L0=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ rocm-core ];
 
-  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru = {
+    updateScript = rocmUpdateScript { inherit finalAttrs; };
+    tests.cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+  };
 
   meta = {
     description = "CMake modules for common build tasks for the ROCm stack";
     homepage = "https://github.com/ROCm/rocm-cmake";
+    changelog = "https://github.com/ROCm/rocm-cmake/releases/tag/${finalAttrs.src.tag}";
+    cmakeConfigModules = [
+      "ROCM"
+      "ROCmCMakeBuildTools"
+    ];
     license = lib.licenses.mit;
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.unix;
