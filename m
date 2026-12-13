From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn-frontend: 1.34.0 -> 1.35.1
Date: Sun, 13 Dec 2026 13:38:00 +0000
Message-ID: <601860.patch.b2fad855eae0@nixpkgs.nixlore.dev>
In-Reply-To: <601860@nixpkgs.nixlore.dev>
References: <601860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601860/commits/b2fad855eae04f42eaf5810e2fe1b7f4a85eaf32
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cudnn-frontend/compare/v1.34.0...v1.35.1

Changelog: https://github.com/NVIDIA/cudnn-frontend/releases/tag/v1.35.1
---
 .../cuda-modules/packages/cudnn-frontend/package.nix       | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index f29e81e8a8ae..8137cd0a9e4a 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.34.0";
+  version = "1.35.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SSerRbEFy+f1Z5sMY3XOgwnjmtv1iOo0VIEiXSnSAyA=";
+    tag = finalAttrs.version;
+    hash = "sha256-/xKvG1/URTiNc219H5gyqve1scTUu1uefg0gSlMLux0=";
   };
 
   # nlohmann_json should be the only vendored dependency.
@@ -138,7 +138,6 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater {
     inherit (finalAttrs) pname version;
-    rev-prefix = "v";
     # Skip pre-releases (e.g. 1.32.0.dev74371060, 1.31.0-rc.72477416)
     ignoredVersions = "(\\.dev|-rc)";
   };
