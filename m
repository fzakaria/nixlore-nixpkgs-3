From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zc-buildout: 5.1.1 -> 6.1.0
Date: Sat, 26 Dec 2026 17:01:25 +0000
Message-ID: <607697.patch.db7d3f31feed@nixpkgs.nixlore.dev>
In-Reply-To: <607697@nixpkgs.nixlore.dev>
References: <607697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607697/commits/db7d3f31feedf5c303fff7d4cf2ae13ce65d7572
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 36f2800ae0acaa3e48fa06d0e6f90466d5a7faca)
---
 .../python-modules/zc-buildout/default.nix        | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zc-buildout/default.nix b/pkgs/development/python-modules/zc-buildout/default.nix
index ec2e9853cf0d..ad10cb9445a2 100644
--- a/pkgs/development/python-modules/zc-buildout/default.nix
+++ b/pkgs/development/python-modules/zc-buildout/default.nix
@@ -2,25 +2,34 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  packaging,
   pip,
+  platformdirs,
   setuptools,
+  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "zc-buildout";
-  version = "5.1.1";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "buildout";
     repo = "buildout";
     tag = version;
-    hash = "sha256-Z47j0RbQXP4DjJM+Fz0FXP2DuXwqluV64uCbioWtqW4=";
+    hash = "sha256-qZ+FNBQih6DBWH9gZehIVb/0VWsQlDhqD0LEijInEf4=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ pip ];
+  dependencies = [
+    packaging
+    pip
+    platformdirs
+    setuptools
+    wheel
+  ];
 
   doCheck = false; # Missing package & BLOCKED on "zc.recipe.egg"
 
