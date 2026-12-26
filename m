From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensordict: 0.15.7 -> 0.16.2
Date: Sat, 26 Dec 2026 13:22:25 +0000
Message-ID: <607634.patch.b24f20f5f426@nixpkgs.nixlore.dev>
In-Reply-To: <607634@nixpkgs.nixlore.dev>
References: <607634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607634/commits/b24f20f5f42639ca1338a8603c82a5488a98be5c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.7...v0.16.2

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.16.2
---
 pkgs/development/python-modules/tensordict/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index dafaa5b91ea3..32fc47acaf19 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.7";
+  version = "0.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-btMoRcELxGwLCpYn1VFlSx1mitvQxUiOf5YFqlfsoyo=";
+    hash = "sha256-vcyZuxVNX7IHfCvRczOeY3+O1osyGRzCWQ6pXh3jqqQ=";
   };
 
   build-system = [
@@ -79,9 +79,6 @@ buildPythonPackage (finalAttrs: {
 
     # hangs forever on some CPUs
     "test_map_iter_interrupt_early"
-
-    # AssertionError: assert 'a string!' == 'a metadata!'
-    "test_save_load_memmap"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # RuntimeError: Failed to initialize cpuinfo!
