From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.zigpy-cc: drop
Date: Fri, 25 Dec 2026 01:12:11 +0000
Message-ID: <607097.patch.8b35e52e7f43@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/8b35e52e7f435a8424fdba4aa921e6bd606f8558
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-cc/default.nix       | 61 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zigpy-cc/default.nix

diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
deleted file mode 100644
index cfc56c282329..000000000000
--- a/pkgs/development/python-modules/zigpy-cc/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  asynctest,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pyserial-asyncio,
-  pytest-asyncio,
-  pytestCheckHook,
-  zigpy,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "zigpy-cc";
-  version = "0.5.2";
-  pyproject = true;
-
-  # https://github.com/Martiusweb/asynctest/issues/152
-  # broken by upstream python bug with asynctest and
-  # is used exclusively by home-assistant with python 3.8
-
-  src = fetchFromGitHub {
-    owner = "zigpy";
-    repo = "zigpy-cc";
-    tag = finalAttrs.version;
-    hash = "sha256-U3S8tQ3zPlexZDt5GvCd+rOv7CBVeXJJM1NGe7nRl2o=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pyserial-asyncio
-    zigpy
-  ];
-
-  doCheck = false; # asynctest unsupported on 3.11+
-
-  nativeCheckInputs = [
-    asynctest
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    "test_incoming_msg"
-    "test_incoming_msg2"
-    "test_deser"
-    # Fails in sandbox
-    "tests/test_application.py "
-  ];
-
-  pythonImportsCheck = [ "zigpy_cc" ];
-
-  meta = {
-    description = "Library which communicates with Texas Instruments CC2531 radios for zigpy";
-    homepage = "https://github.com/zigpy/zigpy-cc";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ mvnetbiz ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8976d2b3e1e4..571de55b0b27 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -1027,6 +1027,7 @@ mapAliases {
   zebrafy = throw "'zebrafy' has been removed due to lack of upstream maintenance"; # Added 2026-05-11
   zetup = throw "'zetup' has been removed because it is unmaintained"; # Added 2026-01-19
   zeversolarlocal = throw "'zeversolarlocal' has been removed because it is unmaintained"; # Added 2026-01-28
+  zigpy-cc = throw "'zigpy-cc' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   zope_component = throw "'zope_component' has been renamed to/replaced by 'zope-component'"; # Converted to throw 2025-10-29
   zope_configuration = throw "'zope_configuration' has been renamed to/replaced by 'zope-configuration'"; # Converted to throw 2025-10-29
   zope_contenttype = throw "'zope_contenttype' has been renamed to/replaced by 'zope-contenttype'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9519f5a193b7..e99abd200677 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23473,8 +23473,6 @@ self: super: with self; {
 
   zigpy = callPackage ../development/python-modules/zigpy { };
 
-  zigpy-cc = callPackage ../development/python-modules/zigpy-cc { };
-
   zigpy-deconz = callPackage ../development/python-modules/zigpy-deconz { };
 
   zigpy-xbee = callPackage ../development/python-modules/zigpy-xbee { };
