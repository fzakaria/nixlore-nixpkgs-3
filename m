From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.weconnect: drop
Date: Mon, 28 Dec 2026 23:26:53 +0000
Message-ID: <608721.patch.f8314b47b130@nixpkgs.nixlore.dev>
In-Reply-To: <608721@nixpkgs.nixlore.dev>
References: <608721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608721/commits/f8314b47b1302ccc6eef8547a084a47278ece647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weconnect/default.nix      | 71 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/development/python-modules/weconnect/default.nix

diff --git a/pkgs/development/python-modules/weconnect/default.nix b/pkgs/development/python-modules/weconnect/default.nix
deleted file mode 100644
index 9630b198e69c..000000000000
--- a/pkgs/development/python-modules/weconnect/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  ascii-magic,
-  buildPythonPackage,
-  fetchFromGitHub,
-  oauthlib,
-  pillow,
-  pyjwt,
-  pytest-cov-stub,
-  pytestCheckHook,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "weconnect";
-  version = "0.60.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tillsteinbach";
-    repo = "WeConnect-python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-llAWCjhP/fwI+H8BRpMYxba8jC+WDc66xkUDwT3NHcA=";
-  };
-
-  postPatch = ''
-    substituteInPlace weconnect/__version.py \
-      --replace-fail "0.0.0dev" "${finalAttrs.version}"
-    substituteInPlace setup.py \
-      --replace-fail "setup_requires=SETUP_REQUIRED" "setup_requires=[]" \
-      --replace-fail "tests_require=TEST_REQUIRED" "tests_require=[]"
-    substituteInPlace pytest.ini \
-      --replace-fail "required_plugins = pytest-cov" ""
-  '';
-
-  pythonRelaxDeps = [
-    "oauthlib"
-    "requests"
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    oauthlib
-    pyjwt
-    requests
-  ];
-
-  optional-dependencies = {
-    Images = [
-      ascii-magic
-      pillow
-    ];
-  };
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "weconnect" ];
-
-  meta = {
-    description = "Python client for the Volkswagen WeConnect Services";
-    homepage = "https://github.com/tillsteinbach/WeConnect-python";
-    changelog = "https://github.com/tillsteinbach/WeConnect-python/releases/tag/v${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 32f43c59faae..dc343dfb00bf 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -907,6 +907,7 @@ mapAliases {
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
+  weconnect = throw "'weconnect' has been removed because access to the WeConnect API was restricted"; # add 2026-12-28
   weconnect-mqtt = throw "'weconnect-mqtt' has been removed because access to the WeConnect API was restricted"; # add 2026-12-28
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
   whois = throw "'whois' has been removed because it is no longer supported upstream. Consider using whoisdomain instead."; # Added 2026-11-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2de6b4fd9ad6..5d5d56496bd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23162,8 +23162,6 @@ self: super: with self; {
 
   webthing-ws = callPackage ../development/python-modules/webthing-ws { };
 
-  weconnect = callPackage ../development/python-modules/weconnect { };
-
   weheat = callPackage ../development/python-modules/weheat { };
 
   werkzeug = callPackage ../development/python-modules/werkzeug { };
