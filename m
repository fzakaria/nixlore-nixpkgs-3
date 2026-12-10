From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cuda-bindings: 13.5.0 -> 13.5.1
Date: Thu, 10 Dec 2026 09:34:16 +0000
Message-ID: <600253.patch.5d87752d4174@nixpkgs.nixlore.dev>
In-Reply-To: <600253@nixpkgs.nixlore.dev>
References: <600253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600253/commits/5d87752d41743bf96aa0b6f4359a4ba93a7da1b2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/v13.5.0...v13.5.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/cuda-bindings/13_5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/13_5.nix b/pkgs/development/python-modules/cuda-bindings/13_5.nix
index 2923c76016bd..89b89318d088 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_5.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_5.nix
@@ -3,11 +3,11 @@
   cudaLibPaths,
 }:
 {
-  version = "13.5.0";
+  version = "13.5.1";
   # The CUDA 13 bindings moved to their own source root in 13.5
   # https://github.com/NVIDIA/cuda-python/pull/3147
   sourceDir = "cuda_bindings_13";
-  sourceHash = "sha256-9cQS4WFXkR4BynrfdPaeG3+oFd4DPMJt3E+zPyTixJQ=";
+  sourceHash = "sha256-VfhY/fn496LbTPTXb19T3HHG+MAxnDBolLo3vFg369g=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_5.patch {
     inherit (cudaLibPaths)
