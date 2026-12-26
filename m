From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/57] python3Packages.numcodecs: use fetchFromGitHub
Date: Sat, 26 Dec 2026 21:42:52 +0000
Message-ID: <607782.patch.b5c371b39d9f@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/b5c371b39d9f66559f52009b9780ff872251483a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226214252.A2kAYkdjv-m499_MiZORfRgwWBEpJvvYpW6OTRRGLiA@z>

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
