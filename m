From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.bond-api: drop
Date: Fri, 25 Dec 2026 01:10:48 +0000
Message-ID: <607097.patch.6b2af71d6006@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/6b2af71d6006a3f6300f2e0971cec0fffb21aabf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bond-api/default.nix       | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bond-api/default.nix

diff --git a/pkgs/development/python-modules/bond-api/default.nix b/pkgs/development/python-modules/bond-api/default.nix
deleted file mode 100644
index f0f86201f87c..000000000000
--- a/pkgs/development/python-modules/bond-api/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  aiohttp,
-  aioresponses,
-  pytest-asyncio,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "bond-api";
-  version = "0.1.18";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "prystupa";
-    repo = "bond-api";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-+87/j94eHyW3EMMBK+aXaNTVoNxsixeLusyBsPWa9yM=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  nativeCheckInputs = [
-    aioresponses
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "bond_api" ];
-
-  meta = {
-    description = "Asynchronous Python wrapper library over Bond Local API";
-    homepage = "https://github.com/prystupa/bond-api";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e0d4fd3d5667..b3d0bcfe0e17 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -168,6 +168,7 @@ mapAliases {
   bme280spi = throw "'bme280spi' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   bme680 = throw "'bme680' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
+  bond-api = throw "'bond-api' was removed because Home Assistant now uses 'bond-async'"; # added 2026-12-24
   brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
   bsddb3 = throw "'bsddb3' has been removed because it was deprecated in favor of 'berkeleydb'"; # added 2026-01-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 913ecaea0b7b..c0767c2c6c12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2627,8 +2627,6 @@ self: super: with self; {
 
   boltztrap2 = callPackage ../development/python-modules/boltztrap2 { };
 
-  bond-api = callPackage ../development/python-modules/bond-api { };
-
   bond-async = callPackage ../development/python-modules/bond-async { };
 
   bonsai = callPackage ../development/python-modules/bonsai { };
