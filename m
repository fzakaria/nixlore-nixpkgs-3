From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.numcodecs: use fetchFromGitHub
Date: Sat, 26 Dec 2026 21:45:28 +0000
Message-ID: <607784.patch.f48c3a100414@nixpkgs.nixlore.dev>
In-Reply-To: <607784@nixpkgs.nixlore.dev>
References: <607784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607784/commits/f48c3a100414e425b1e093bec207b3039e4891f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0d2f18bd3478285cd14ed1fed68b89571e74ed9)
---
 pkgs/development/python-modules/numcodecs/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index 97b26ed5f709..f9d1471ef291 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -33,9 +33,12 @@ buildPythonPackage (finalAttrs: {
   version = "0.16.5";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-DQ+2CFL4TAvZVDzE0que79N/yO/MQQrNR3fmKh0wAxg=";
+  src = fetchFromGitHub {
+    owner = "zarr-developers";
+    repo = "numcodecs";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-H/sds2Unnk0MSORFPY5ye2ASx4ub0w522BikCxeYbwo=";
   };
 
   build-system = [
