From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.weconnect-mqtt: drop
Date: Mon, 28 Dec 2026 23:26:52 +0000
Message-ID: <608721.patch.8f74d7326b6c@nixpkgs.nixlore.dev>
In-Reply-To: <608721@nixpkgs.nixlore.dev>
References: <608721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608721/commits/8f74d7326b6cea2566cc377613882e3e9e572ee0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weconnect-mqtt/default.nix | 63 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/weconnect-mqtt/default.nix

diff --git a/pkgs/development/python-modules/weconnect-mqtt/default.nix b/pkgs/development/python-modules/weconnect-mqtt/default.nix
deleted file mode 100644
index 2a482e76f8cc..000000000000
--- a/pkgs/development/python-modules/weconnect-mqtt/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  paho-mqtt,
-  pytest-cov-stub,
-  pytestCheckHook,
-  python-dateutil,
-  setuptools,
-  weconnect,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "weconnect-mqtt";
-  version = "0.49.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tillsteinbach";
-    repo = "WeConnect-mqtt";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-69p7lAO7W+odrm1kLhvB8v4kNKx6IWBUSOQKgrxVCCY=";
-  };
-
-  postPatch = ''
-    substituteInPlace weconnect_mqtt/__version.py \
-      --replace-fail "0.0.0dev" "${finalAttrs.version}"
-    substituteInPlace requirements.txt \
-      --replace-fail "weconnect[Images]~=" "weconnect>="
-    substituteInPlace pytest.ini \
-      --replace-fail "required_plugins = pytest-cov" ""
-  '';
-
-  pythonRelaxDeps = [
-    "paho-mqtt"
-    "python-dateutil"
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    paho-mqtt
-    python-dateutil
-    weconnect
-  ]
-  ++ weconnect.optional-dependencies.Images;
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "weconnect_mqtt" ];
-
-  meta = {
-    description = "Python client that publishes data from Volkswagen WeConnect";
-    homepage = "https://github.com/tillsteinbach/WeConnect-mqtt";
-    changelog = "https://github.com/tillsteinbach/WeConnect-mqtt/releases/tag/v${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "weconnect-mqtt";
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4591f2d7162b..32f43c59faae 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -907,6 +907,7 @@ mapAliases {
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
+  weconnect-mqtt = throw "'weconnect-mqtt' has been removed because access to the WeConnect API was restricted"; # add 2026-12-28
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
   whois = throw "'whois' has been removed because it is no longer supported upstream. Consider using whoisdomain instead."; # Added 2026-11-14
   worldengine = throw "worldengine has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..2de6b4fd9ad6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23164,8 +23164,6 @@ self: super: with self; {
 
   weconnect = callPackage ../development/python-modules/weconnect { };
 
-  weconnect-mqtt = callPackage ../development/python-modules/weconnect-mqtt { };
-
   weheat = callPackage ../development/python-modules/weheat { };
 
   werkzeug = callPackage ../development/python-modules/werkzeug { };
