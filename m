From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-pathfinder: 1.9.1 -> 1.10.0
Date: Tue, 15 Dec 2026 17:13:57 +0000
Message-ID: <602862.patch.3f5656ed15f2@nixpkgs.nixlore.dev>
In-Reply-To: <602862@nixpkgs.nixlore.dev>
References: <602862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602862/commits/3f5656ed15f264b50f696204cfe65bb7811c795e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/cuda-pathfinder-v1.9.1...cuda-pathfinder-v1.10.0

Changelog: https://nvidia.github.io/cuda-python/cuda-pathfinder/1.10.0/release/1.10.0-notes.html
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
