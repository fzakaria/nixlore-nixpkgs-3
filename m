From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.crownstone-uart: drop
Date: Fri, 25 Dec 2026 01:10:57 +0000
Message-ID: <607097.patch.fc5e03166767@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/fc5e031667676fc2269bbab9ef8eef38db82dad0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../crownstone-uart/default.nix               | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/crownstone-uart/default.nix

diff --git a/pkgs/development/python-modules/crownstone-uart/default.nix b/pkgs/development/python-modules/crownstone-uart/default.nix
deleted file mode 100644
index a5d74a2802d2..000000000000
--- a/pkgs/development/python-modules/crownstone-uart/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  crownstone-core,
-  buildPythonPackage,
-  pyserial,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "crownstone-uart";
-  version = "2.7.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "crownstone";
-    repo = "crownstone-lib-python-uart";
-    tag = finalAttrs.version;
-    hash = "sha256-Sc6BCIRbf1+GraTScmV4EAgwtSE/JXNe0f2XhKyACIY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    crownstone-core
-    pyserial
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "crownstone_uart" ];
-
-  meta = {
-    description = "Python module for communicating with Crownstone USB dongles";
-    homepage = "https://github.com/crownstone/crownstone-lib-python-uart";
-    changelog = "https://github.com/crownstone/crownstone-lib-python-uart/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2ff6d227253c..fd66f8fd1cff 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -212,6 +212,7 @@ mapAliases {
   crontab = throw "'crontab' has been removed, migrate to either 'python-crontab' or 'parse-crontab'"; # Added 2026-08-25
   crownstone-cloud = throw "'crownstone-cloud' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   crownstone-sse = throw "'crownstone-sse' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  crownstone-uart = throw "'crownstone-uart' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   cx_Freeze = throw "'cx_Freeze' has been renamed to/replaced by 'cx-freeze'"; # Converted to throw 2025-10-29
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
   cyclonedds-python = cyclonedds; # added 2026-11-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c7c4c08bb4e..d1b3fab41aa8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3869,8 +3869,6 @@ self: super: with self; {
 
   crownstone-core = callPackage ../development/python-modules/crownstone-core { };
 
-  crownstone-uart = callPackage ../development/python-modules/crownstone-uart { };
-
   crypt4gh = callPackage ../development/python-modules/crypt4gh { };
 
   cryptg = callPackage ../development/python-modules/cryptg { };
