From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cutlass: 4.8.1 -> 4.9.0
Date: Sat, 26 Dec 2026 02:37:34 +0000
Message-ID: <607476.patch.13d7280decd1@nixpkgs.nixlore.dev>
In-Reply-To: <607476@nixpkgs.nixlore.dev>
References: <607476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607476/commits/13d7280decd175ec125f0a44dd6b129973e19318
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cutlass.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index 52d99e99c7eb..484cda08733b 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -46,13 +46,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cutlass";
-  version = "4.8.1";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gc3HqRZGTapmCisThmEQQqbn1NenObxGK/bM0rtKaPg=";
+    hash = "sha256-uDH8JqS30l7iZQp7SlvtIFlFXWCEiYTxCZd8t22cPhk=";
   };
 
   # TODO: As a header-only library, we should make sure we have an `include` directory or similar which is not a
