From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-pathfinder: 1.9.1 -> 1.10.1
Date: Sat, 19 Dec 2026 03:29:42 +0000
Message-ID: <604504.patch.7b74429b1028@nixpkgs.nixlore.dev>
In-Reply-To: <604504@nixpkgs.nixlore.dev>
References: <604504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604504/commits/7b74429b10283cd4506c15266ae2cb7353abc199
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index ae99423a9856..4eac0770f8ed 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cuda-pathfinder";
-  version = "1.9.1";
+  version = "1.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
       sed -i 's/^ref-names: .*$/ref-names: tag: cuda-pathfinder-v${finalAttrs.version}/' "$out/.git_archival.txt"
       grep -qx 'ref-names: tag: cuda-pathfinder-v${finalAttrs.version}' "$out/.git_archival.txt"
     '';
-    hash = "sha256-hZtIoPUp0bCjX+jKO7wmyXwBgHfAmq5wE/aLt+Q8SZQ=";
+    hash = "sha256-sRSdCOd1DZpBGgZvJVgN/hzxPn/XvK1fZQMTszSbMh0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_pathfinder";
