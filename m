From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-rust: 1.13.0 -> 1.14.0
Date: Thu, 31 Dec 2026 02:11:41 +0000
Message-ID: <609682.patch.d4066258aa97@nixpkgs.nixlore.dev>
In-Reply-To: <609682@nixpkgs.nixlore.dev>
References: <609682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609682/commits/d4066258aa976c9f488848301d39590d662c44bc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyO3/setuptools-rust/compare/v1.13.0...v1.14.0

Changelog: https://github.com/PyO3/setuptools-rust/releases/tag/v1.14.0
---
 .../python-modules/setuptools-rust/default.nix      | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index 71e2bda6fd30..1b7130112e65 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   maturin,
   rustPlatform,
   rustc,
@@ -17,13 +17,14 @@
 }:
 buildPythonPackage rec {
   pname = "setuptools-rust";
-  version = "1.13.0";
+  version = "1.14.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "setuptools_rust";
-    inherit version;
-    hash = "sha256-8q/PS67uaJkQzknPqKrU4IzOcvQXRJvMMokbhmT9xyY=";
+  src = fetchFromGitHub {
+    owner = "PyO3";
+    repo = "setuptools-rust";
+    tag = "v${version}";
+    hash = "sha256-GpWVdxnZZyNz7RXNylAQgev9VLu5W7BmuuiPmWwQmcA=";
   };
 
   build-system = [
