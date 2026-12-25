From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.aiolifx-themes: drop
Date: Fri, 25 Dec 2026 01:10:37 +0000
Message-ID: <607097.patch.a9e8c226b682@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/a9e8c226b6827bbbae4b6a4af55c0d7b7db462c1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiolifx-themes/default.nix | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiolifx-themes/default.nix

diff --git a/pkgs/development/python-modules/aiolifx-themes/default.nix b/pkgs/development/python-modules/aiolifx-themes/default.nix
deleted file mode 100644
index d710bc1c8947..000000000000
--- a/pkgs/development/python-modules/aiolifx-themes/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  aiolifx,
-  async-timeout,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
-  pythonOlder,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "aiolifx-themes";
-  version = "1.0.4";
-  pyproject = true;
-
-  disabled = pythonOlder "3.12";
-
-  src = fetchFromGitHub {
-    owner = "Djelibeybi";
-    repo = "aiolifx-themes";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-FTQu8dvm3myRsMC2SKlvIk0MkRIuDPVv5Zxnw5IrPv4=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [ aiolifx ];
-
-  nativeCheckInputs = [
-    async-timeout
-    pytestCheckHook
-    pytest-asyncio
-    pytest-cov-stub
-  ];
-
-  pythonImportsCheck = [ "aiolifx_themes" ];
-
-  meta = {
-    description = "Color themes for LIFX lights running on aiolifx";
-    homepage = "https://github.com/Djelibeybi/aiolifx-themes";
-    changelog = "https://github.com/Djelibeybi/aiolifx-themes/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lukegb ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 93b77c4144ac..23cc8a946f06 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -88,6 +88,7 @@ mapAliases {
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiolifx-connection = throw "'aiolifx-connection' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiolifx-effects = throw "'aiolifx-effects' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
+  aiolifx-themes = throw "'aiolifx-themes' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e54f9fbf643d..a8cc9db9a2d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -434,8 +434,6 @@ self: super: with self; {
 
   aiolifx = callPackage ../development/python-modules/aiolifx { };
 
-  aiolifx-themes = callPackage ../development/python-modules/aiolifx-themes { };
-
   aiolimiter = callPackage ../development/python-modules/aiolimiter { };
 
   aiolookin = callPackage ../development/python-modules/aiolookin { };
