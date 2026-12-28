From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] python3Packages.nvtx: use the source package for CUDA 12.6 and 12.8
Date: Mon, 28 Dec 2026 03:58:29 +0000
Message-ID: <608339.patch.0193e3090ff0@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/0193e3090ff00f2da337035ff048625dcde6dec3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035829.sGSEuP_dZGPqJC7-ZI5xskRSvtA8Heto__E6tmAEYLY@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87cf06a4bafd..f4a6c776120a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12703,7 +12703,7 @@ self: super: with self; {
   nvtx = callPackage ../development/python-modules/nvtx {
     # Only for its source and versions. Every CUDA package set from 12.9 on has the same source
     # build, while earlier ones (possibly the default cudaPackages) use the redistributable.
-    inherit (pkgs.cudaPackages) nvtx;
+    inherit (pkgs.cudaPackages_13) nvtx;
   };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };
