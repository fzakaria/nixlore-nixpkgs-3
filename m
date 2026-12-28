From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] python3Packages.nvtx: use the source package for CUDA 12.6 and 12.8
Date: Mon, 28 Dec 2026 03:58:29 +0000
Message-ID: <608339.patch.32cb78f8b11f@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/32cb78f8b11f984a3ff80b411acb734d3275b7a0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ceace88d2d57..2f2ab9d17dc5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12709,7 +12709,7 @@ self: super: with self; {
   nvtx = callPackage ../development/python-modules/nvtx {
     # Only for its source and versions. Every CUDA package set from 12.9 on has the same source
     # build, while earlier ones (possibly the default cudaPackages) use the redistributable.
-    inherit (pkgs.cudaPackages) nvtx;
+    inherit (pkgs.cudaPackages_13) nvtx;
   };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };
