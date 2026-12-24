From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-tile.gpuCheck: fix build
Date: Thu, 24 Dec 2026 05:42:17 +0000
Message-ID: <606786.patch.92117c5bb960@nixpkgs.nixlore.dev>
In-Reply-To: <606786@nixpkgs.nixlore.dev>
References: <606786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606786/commits/92117c5bb960c7aa16a7452f5665458daed64fc4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/cuda-tile/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 5ec832843a2a..0913a3a60dfc 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -158,6 +158,9 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   disabledTestPaths = [
     # Separate packages (task_scheduling, tile_preview, cuda-lang), not installed here; upstream's CI ignores them too
     "experimental"
+
+    # tileiras SIGSEGVs compiling this argmin variant on sm89.
+    "test/test_reduction.py::test_reduce_argmaxmin[argmax-False-i16-16-shape1]"
   ];
 
   disabledTests = [
