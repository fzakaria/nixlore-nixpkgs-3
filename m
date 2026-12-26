From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cudaPackages.cutlass: 4.8.1 -> 4.9.1
Date: Sat, 26 Dec 2026 02:37:34 +0000
Message-ID: <607476.patch.caba264e22e6@nixpkgs.nixlore.dev>
In-Reply-To: <607476@nixpkgs.nixlore.dev>
References: <607476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607476/commits/caba264e22e63a8680dbc77a63037ee7fa5e7bf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226023734.XfpMvufGUkKNGUkCKqfAOlV6VUQ3G74q8Ly_0i_VA4w@z>

Diff: https://github.com/NVIDIA/cutlass/compare/v4.8.1...v4.9.1

Changelog: https://github.com/NVIDIA/cutlass/releases/tag/v4.9.1
---
 pkgs/development/cuda-modules/packages/cutlass.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index 52d99e99c7eb..018e868ff8bc 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -46,13 +46,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cutlass";
-  version = "4.8.1";
+  version = "4.9.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gc3HqRZGTapmCisThmEQQqbn1NenObxGK/bM0rtKaPg=";
+    hash = "sha256-PjBCHx+uuku2O9dXRBJRsfF7lvmMSud4j9IiBhnt/8k=";
   };
 
   # TODO: As a header-only library, we should make sure we have an `include` directory or similar which is not a
