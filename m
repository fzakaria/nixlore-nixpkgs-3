From: "Flero" <flero@flero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: fix build failure with cuda
Date: Tue, 01 Dec 2026 06:08:42 +0000
Message-ID: <595959.patch.3f4c447d8046@nixpkgs.nixlore.dev>
In-Reply-To: <595959@nixpkgs.nixlore.dev>
References: <595959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595959/commits/3f4c447d8046d8f6d1abf274220a62cb7d3daf82
X-GitHub-Login: flerouwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 066f3af990a1..f8b6bd3e932d 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -8,6 +8,9 @@
   cm256cc,
   cmake,
   codec2,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
   dsdcc,
   faad2,
   fetchFromGitHub,
@@ -72,7 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     qt6.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
     airspy
@@ -124,7 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtwayland
     qt6Packages.qtwebengine
   ]
-  ++ lib.optionals withSDRplay [ sdrplay ];
+  ++ lib.optionals withSDRplay [ sdrplay ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
 
   cmakeFlags = [
     (lib.cmakeFeature "APT_DIR" aptdec.outPath)
