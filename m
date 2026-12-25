From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.teslajsonpy: drop
Date: Fri, 25 Dec 2026 01:12:01 +0000
Message-ID: <607097.patch.a33d88d245d8@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/a33d88d245d85dec21c52a4d60bca6e5dc59e6c4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/teslajsonpy/default.nix    | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/teslajsonpy/default.nix

diff --git a/pkgs/development/python-modules/teslajsonpy/default.nix b/pkgs/development/python-modules/teslajsonpy/default.nix
deleted file mode 100644
index b877e45c7e40..000000000000
--- a/pkgs/development/python-modules/teslajsonpy/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  aiohttp,
-  authcaptureproxy,
-  backoff,
-  beautifulsoup4,
-  buildPythonPackage,
-  fetchFromGitHub,
-  httpx,
-  orjson,
-  poetry-core,
-  pytest-asyncio,
-  pytestCheckHook,
-  tenacity,
-  wrapt,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "teslajsonpy";
-  version = "3.15.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "zabuldon";
-    repo = "teslajsonpy";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hPb39qaFUZbUmUfyDvsIagu7WxKZaL138uDj1S6eWGw=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    authcaptureproxy
-    aiohttp
-    backoff
-    beautifulsoup4
-    httpx
-    orjson
-    tenacity
-    wrapt
-  ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "teslajsonpy" ];
-
-  meta = {
-    description = "Python library to work with Tesla API";
-    homepage = "https://github.com/zabuldon/teslajsonpy";
-    changelog = "https://github.com/zabuldon/teslajsonpy/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f482a1bcda2a..28331261d376 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -934,6 +934,7 @@ mapAliases {
   tensorflow-tensorboard = throw "'tensorflow-tensorboard' has been renamed to/replaced by 'tensorboard'"; # Converted to throw 2025-10-29
   tensorflow-tensorboard_2 = throw "'tensorflow-tensorboard_2' has been renamed to/replaced by 'tensorflow-tensorboard'"; # Converted to throw 2025-10-29
   termstyle = throw "'termstyle' has been removed, since it is unmaintained upstream"; # Added 2026-07-24
+  teslajsonpy = throw "'teslajsonpy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   testing-postgresql = throw "testing-postgresql has been removed, since it is unmaintained since 2017"; # added 2025-05-25
   textwrap3 = throw "'textwrap3' has been removed, since it had no consumers in nixpkgs"; # Added 2026-07-24
   tgcrypto = throw "'tgcrypto' has been removed as it was archived upstream"; # Added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 584ac3aaaf9b..68419485a438 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20926,8 +20926,6 @@ self: super: with self; {
 
   tesla-wall-connector = callPackage ../development/python-modules/tesla-wall-connector { };
 
-  teslajsonpy = callPackage ../development/python-modules/teslajsonpy { };
-
   teslemetry-stream = callPackage ../development/python-modules/teslemetry-stream { };
 
   tess = callPackage ../development/python-modules/tess { };
