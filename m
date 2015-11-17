From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/39] release-python.nix: automatically detect buildPythonPackage
Date: Tue, 17 Nov 2015 10:53:38 +0000
Message-ID: <11086.patch.c6c58dc92ddd@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086/commits/c6c58dc92ddd02b54bc0b999eae09a85bbec6d84
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/generic/default.nix        |  2 ++
 pkgs/top-level/release-python.nix             | 20 ++++++++++++-------
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 048576e0741e..e836ed3f93bb 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -127,5 +127,7 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled"] // {
   } // meta // {
     # add extra maintainer(s) to every package
     maintainers = (meta.maintainers or []) ++ [ chaoflow iElectric ];
+    # a marker for release utilies to discover python packages
+    isBuildPythonPackage = python.meta.platforms;
   };
 })
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 1c654272bb8e..79bbd9d21a0d 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -9,12 +9,18 @@
   supportedSystems ? [ "x86_64-linux" ]
 }:
 
+with import ../../lib;
 with import ./release-lib.nix {inherit supportedSystems; };
 
-(mapTestOn {
-  pypyPackages = packagePlatforms pkgs.pypyPackages;
-  pythonPackages = packagePlatforms pkgs.pythonPackages;
-  python33Packages = packagePlatforms pkgs.python33Packages;
-  python34Packages = packagePlatforms pkgs.python34Packages;
-  python35Packages = packagePlatforms pkgs.python35Packages;
-})
+let
+  packagePython = mapAttrs (name: value:
+    let res = builtins.tryEval (
+      if isDerivation value then
+        value.meta.isBuildPythonPackage or []
+      else if value.recurseForDerivations or false || value.recurseForRelease or false then
+        packagePython value
+      else
+        []);
+    in if res.success then res.value else []
+    );
+in (mapTestOn (packagePython pkgs))
