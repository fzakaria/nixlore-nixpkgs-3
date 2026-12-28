From: "Phani Rithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/al/alive2/package.nix
Date: Mon, 28 Dec 2026 01:43:15 +0000
Message-ID: <608292.patch.95d88e054c41@nixpkgs.nixlore.dev>
In-Reply-To: <608292@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292/commits/95d88e054c419263f09b34764c9b6a07af84190c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
---
 pkgs/by-name/al/alive2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index 8781f517cc8d..4095b8db06eb 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -68,7 +68,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   };
 
   preConfigure = ''
-    cmakeFlagsArray+=("-DTEST_NTHREADS=$NIX_BUILD_CORES")
+    appendToVar cmakeFlags "-DTEST_NTHREADS=$NIX_BUILD_CORES"
   '';
 
   preBuild = ''
