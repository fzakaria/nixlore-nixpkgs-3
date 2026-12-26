From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensordict: 0.15.7 -> 0.17.0
Date: Sat, 26 Dec 2026 13:22:25 +0000
Message-ID: <607634.patch.fe21fb24b99a@nixpkgs.nixlore.dev>
In-Reply-To: <607634@nixpkgs.nixlore.dev>
References: <607634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607634/commits/fe21fb24b99a2cb036be2687ba1ecffaa286592a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.7...v0.17.0

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.17.0
---
 pkgs/development/python-modules/tensordict/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index dafaa5b91ea3..40c38da0440f 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -15,7 +15,6 @@
   # dependencies
   cloudpickle,
   numpy,
-  pyvers,
   torch,
 
   # tests
@@ -25,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.7";
+  version = "0.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-btMoRcELxGwLCpYn1VFlSx1mitvQxUiOf5YFqlfsoyo=";
+    hash = "sha256-4OFPdxiFhmissu3pk/HjfJ9DQO618i3+P+0FYH3OKtg=";
   };
 
   build-system = [
@@ -49,7 +48,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     cloudpickle
     numpy
-    pyvers
     torch
   ];
 
@@ -79,9 +77,6 @@ buildPythonPackage (finalAttrs: {
 
     # hangs forever on some CPUs
     "test_map_iter_interrupt_early"
-
-    # AssertionError: assert 'a string!' == 'a metadata!'
-    "test_save_load_memmap"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # RuntimeError: Failed to initialize cpuinfo!
