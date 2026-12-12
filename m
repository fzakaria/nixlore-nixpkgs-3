From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.quart-trio: use finalAttrs
Date: Sat, 12 Dec 2026 15:20:47 +0000
Message-ID: <601400.patch.4b50d2e66ea0@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/4b50d2e66ea0b835d2243c394e160d3c24370c41
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152047.LP2D_KhGvShKL0vPafdNNdkZXH0L36DZAiqX4Wb5A-k@z>

---
 pkgs/development/python-modules/quart-trio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/quart-trio/default.nix b/pkgs/development/python-modules/quart-trio/default.nix
index 332f7a5572b9..d1f8ed4de351 100644
--- a/pkgs/development/python-modules/quart-trio/default.nix
+++ b/pkgs/development/python-modules/quart-trio/default.nix
@@ -19,7 +19,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "quart-trio";
   version = "0.13.0";
   pyproject = true;
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "quart-trio";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-+nK1Ba+aRMlFsniMu0ZaR4pFD6DquMNEAWpXsV/etAY=";
   };
 
@@ -55,8 +55,8 @@ buildPythonPackage rec {
   meta = {
     description = "Quart-Trio is an extension for Quart to support the Trio event loop";
     homepage = "https://github.com/pgjones/quart-trio";
-    changelog = "https://github.com/pgjones/quart-trio/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/pgjones/quart-trio/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
