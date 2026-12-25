From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.aiodukeenergy: drop
Date: Fri, 25 Dec 2026 01:10:32 +0000
Message-ID: <607097.patch.efd14af58695@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/efd14af5869554331943bb97ffe829b1b5ccb5bf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiodukeenergy/default.nix  | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiodukeenergy/default.nix

diff --git a/pkgs/development/python-modules/aiodukeenergy/default.nix b/pkgs/development/python-modules/aiodukeenergy/default.nix
deleted file mode 100644
index 1cccd9e4b4c4..000000000000
--- a/pkgs/development/python-modules/aiodukeenergy/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  aiohttp,
-  aioresponses,
-  buildPythonPackage,
-  fetchFromGitHub,
-  lib,
-  poetry-core,
-  pyjwt,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
-  yarl,
-}:
-
-buildPythonPackage rec {
-  pname = "aiodukeenergy";
-  version = "1.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "hunterjm";
-    repo = "aiodukeenergy";
-    tag = "v${version}";
-    hash = "sha256-//sxl5eOaO6HIEJzxCSxSQaJu5F0sOItawpF3cNTXm0=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    aiohttp
-    pyjwt
-    yarl
-  ];
-
-  pythonImportsCheck = [ "aiodukeenergy" ];
-
-  nativeCheckInputs = [
-    aioresponses
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  meta = {
-    changelog = "https://github.com/hunterjm/aiodukeenergy/blob/${src.tag}/CHANGELOG.md";
-    description = "Asyncio Duke Energy";
-    homepage = "https://github.com/hunterjm/aiodukeenergy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 10997c983be5..b244bf680c94 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -82,6 +82,7 @@ mapAliases {
   advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
   affine-gaps = throw "'affine-gaps' has been renamed to 'affinegaps'"; # Added 2026-11-16
   ailment = throw "'ailment' has been merged into 'angr'"; # Added 2026-08-20
+  aiodukeenergy = throw "'aiodukeenergy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..673ad5c38ed5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -296,8 +296,6 @@ self: super: with self; {
 
   aiodocker = callPackage ../development/python-modules/aiodocker { };
 
-  aiodukeenergy = callPackage ../development/python-modules/aiodukeenergy { };
-
   aioeafm = callPackage ../development/python-modules/aioeafm { };
 
   aioeagle = callPackage ../development/python-modules/aioeagle { };
