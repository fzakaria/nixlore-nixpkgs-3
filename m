From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.numcodecs: use finalAttrs
Date: Sun, 13 Dec 2026 12:22:38 +0000
Message-ID: <601825.patch.79e99aa691a0@nixpkgs.nixlore.dev>
In-Reply-To: <601825@nixpkgs.nixlore.dev>
References: <601825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601825/commits/79e99aa691a0adcb2554aad8cd22418c7d798e81
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numcodecs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index ef6f77ba48fe..97b26ed5f709 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -28,13 +28,13 @@
   zstd,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "numcodecs";
   version = "0.16.5";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-DQ+2CFL4TAvZVDzE0que79N/yO/MQQrNR3fmKh0wAxg=";
   };
 
@@ -68,7 +68,7 @@ buildPythonPackage rec {
     pyzstd
     zstd
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
     # https://github.com/zarr-developers/numcodecs/issues/815
@@ -85,4 +85,4 @@ buildPythonPackage rec {
     description = "Buffer compression and transformation codecs for use in data storage and communication applications";
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
