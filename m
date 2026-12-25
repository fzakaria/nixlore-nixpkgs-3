From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.aiopvpc: drop
Date: Fri, 25 Dec 2026 01:10:40 +0000
Message-ID: <607097.patch.1c4a51994f4e@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/1c4a51994f4e4dc43ecb53ed1127cfaf655f02ed
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopvpc/default.nix        | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiopvpc/default.nix

diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
deleted file mode 100644
index 9c161f46dbcb..000000000000
--- a/pkgs/development/python-modules/aiopvpc/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  aiohttp,
-  async-timeout,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pytest-asyncio,
-  pytest-timeout,
-  pytest-cov-stub,
-  pytestCheckHook,
-  python-dotenv,
-}:
-
-buildPythonPackage rec {
-  pname = "aiopvpc";
-  version = "4.3.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "azogue";
-    repo = "aiopvpc";
-    tag = "v${version}";
-    hash = "sha256-1xeXfhoXRfJ7vrpRPeYmwcAGjL09iNCOm/f4pPvuZLU=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    aiohttp
-    async-timeout
-  ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytest-timeout
-    pytest-cov-stub
-    pytestCheckHook
-    python-dotenv
-  ];
-
-  pythonImportsCheck = [ "aiopvpc" ];
-
-  meta = {
-    description = "Python module to download Spanish electricity hourly prices (PVPC)";
-    homepage = "https://github.com/azogue/aiopvpc";
-    changelog = "https://github.com/azogue/aiopvpc/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 11fcaddbd4f5..2cb723465468 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -92,6 +92,7 @@ mapAliases {
   aionanoleaf = throw "'aionanoleaf' was removed because Home Assistant now uses 'aionanoleaf2'"; # added 2026-12-24
   aiooncue = throw "'aiooncue' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
+  aiopvpc = throw "'aiopvpc' was removed because Home Assistant now uses 'esios-api'"; # added 2026-12-24
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d5b1b21f847..788449acf385 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -504,8 +504,6 @@ self: super: with self; {
 
   aiopvapi = callPackage ../development/python-modules/aiopvapi { };
 
-  aiopvpc = callPackage ../development/python-modules/aiopvpc { };
-
   aiopyarr = callPackage ../development/python-modules/aiopyarr { };
 
   aiopylgtv = callPackage ../development/python-modules/aiopylgtv { };
