From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.crownstone-cloud: drop
Date: Fri, 25 Dec 2026 01:10:55 +0000
Message-ID: <607097.patch.6211fc9101a4@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/6211fc9101a443ee65e0d20666dcc80b076980ff
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../crownstone-cloud/default.nix              | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/crownstone-cloud/default.nix

diff --git a/pkgs/development/python-modules/crownstone-cloud/default.nix b/pkgs/development/python-modules/crownstone-cloud/default.nix
deleted file mode 100644
index dcdf93cf8cf3..000000000000
--- a/pkgs/development/python-modules/crownstone-cloud/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchPypi,
-  certifi,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "crownstone-cloud";
-  version = "1.4.11";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "crownstone_cloud";
-    inherit version;
-    hash = "sha256-s84pK52uMupxQfdMldV14V3nj+yVku1Vw13CRX4o08U=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiohttp
-    certifi
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "crownstone_cloud" ];
-
-  meta = {
-    description = "Python module for communicating with Crownstone Cloud and devices";
-    homepage = "https://github.com/Crownstone-Community/crownstone-lib-python-cloud";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cbc74e7a1d06..f78def54e450 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -210,6 +210,7 @@ mapAliases {
   ConfigArgParse = throw "'ConfigArgParse' has been renamed to/replaced by 'configargparse'"; # Converted to throw 2025-10-29
   configshell = throw "'configshell' has been renamed to/replaced by 'configshell-fb'"; # Converted to throw 2025-10-29
   crontab = throw "'crontab' has been removed, migrate to either 'python-crontab' or 'parse-crontab'"; # Added 2026-08-25
+  crownstone-cloud = throw "'crownstone-cloud' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   cx_Freeze = throw "'cx_Freeze' has been renamed to/replaced by 'cx-freeze'"; # Converted to throw 2025-10-29
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
   cyclonedds-python = cyclonedds; # added 2026-11-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 992cc6d16012..54f56ad733f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3867,8 +3867,6 @@ self: super: with self; {
 
   crowdstrike-falconpy = callPackage ../development/python-modules/crowdstrike-falconpy { };
 
-  crownstone-cloud = callPackage ../development/python-modules/crownstone-cloud { };
-
   crownstone-core = callPackage ../development/python-modules/crownstone-core { };
 
   crownstone-sse = callPackage ../development/python-modules/crownstone-sse { };
