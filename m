From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.crownstone-sse: drop
Date: Fri, 25 Dec 2026 01:10:56 +0000
Message-ID: <607097.patch.fc6772dd84cd@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/fc6772dd84cd007aa9b18e6f4217dee637a2827d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crownstone-sse/default.nix | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/crownstone-sse/default.nix

diff --git a/pkgs/development/python-modules/crownstone-sse/default.nix b/pkgs/development/python-modules/crownstone-sse/default.nix
deleted file mode 100644
index 4ecd7e49aae0..000000000000
--- a/pkgs/development/python-modules/crownstone-sse/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  certifi,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "crownstone-sse";
-  version = "2.0.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "crownstone_sse";
-    inherit version;
-    hash = "sha256-RUqo68UAVGV+JmauKsGlp7dG8FzixHBDnr3eho/IQdY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiohttp
-    certifi
-  ];
-
-  # Tests are only providing coverage
-  doCheck = false;
-
-  pythonImportsCheck = [ "crownstone_sse" ];
-
-  meta = {
-    description = "Python module for listening to Crownstone SSE events";
-    homepage = "https://github.com/Crownstone-Community/crownstone-lib-python-sse";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f78def54e450..2ff6d227253c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -211,6 +211,7 @@ mapAliases {
   configshell = throw "'configshell' has been renamed to/replaced by 'configshell-fb'"; # Converted to throw 2025-10-29
   crontab = throw "'crontab' has been removed, migrate to either 'python-crontab' or 'parse-crontab'"; # Added 2026-08-25
   crownstone-cloud = throw "'crownstone-cloud' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  crownstone-sse = throw "'crownstone-sse' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   cx_Freeze = throw "'cx_Freeze' has been renamed to/replaced by 'cx-freeze'"; # Converted to throw 2025-10-29
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
   cyclonedds-python = cyclonedds; # added 2026-11-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54f56ad733f4..3c7c4c08bb4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3869,8 +3869,6 @@ self: super: with self; {
 
   crownstone-core = callPackage ../development/python-modules/crownstone-core { };
 
-  crownstone-sse = callPackage ../development/python-modules/crownstone-sse { };
-
   crownstone-uart = callPackage ../development/python-modules/crownstone-uart { };
 
   crypt4gh = callPackage ../development/python-modules/crypt4gh { };
