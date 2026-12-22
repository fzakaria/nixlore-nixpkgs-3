From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.extra-platforms: enable tests in test_trait.py
Date: Tue, 22 Dec 2026 17:28:57 +0000
Message-ID: <606043.patch.8085f215d0f1@nixpkgs.nixlore.dev>
In-Reply-To: <606043@nixpkgs.nixlore.dev>
References: <606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606043/commits/8085f215d0f111e9b997a1ace1c52d4f5b549e2f
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kdeldycke/extra-platforms/commit/6d912fb07cf912289b68218822b152f0e3aad59d
---
 pkgs/development/python-modules/extra-platforms/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/extra-platforms/default.nix b/pkgs/development/python-modules/extra-platforms/default.nix
index 8d87cac2c90f..60411a3f6c17 100644
--- a/pkgs/development/python-modules/extra-platforms/default.nix
+++ b/pkgs/development/python-modules/extra-platforms/default.nix
@@ -26,11 +26,6 @@ buildPythonPackage (finalAttrs: {
   # system TLS CA bundle.
   disabledTestMarks = [ "network" ];
 
-  # tests/test_trait.py imports click_extra, which depends on this package, so
-  # the suite cannot run at build time without a cycle. Nothing else in the
-  # module is reachable, pytest failing at collection.
-  disabledTestPaths = [ "tests/test_trait.py" ];
-
   pythonImportsCheck = [ "extra_platforms" ];
 
   meta = {
