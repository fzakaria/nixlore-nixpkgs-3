From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.pyarlo: drop
Date: Fri, 25 Dec 2026 01:11:24 +0000
Message-ID: <607097.patch.b42d3ecc5ff0@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/b42d3ecc5ff06087ffc05a45c13397ca6bad8027
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyarlo/default.nix         | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyarlo/default.nix

diff --git a/pkgs/development/python-modules/pyarlo/default.nix b/pkgs/development/python-modules/pyarlo/default.nix
deleted file mode 100644
index 67b8c6a9d320..000000000000
--- a/pkgs/development/python-modules/pyarlo/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  mock,
-  pytestCheckHook,
-  requests,
-  requests-mock,
-  setuptools,
-  sseclient-py,
-}:
-
-buildPythonPackage (finalattrs: {
-  pname = "pyarlo";
-  version = "0.2.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tchellomello";
-    repo = "python-arlo";
-    tag = finalattrs.version;
-    hash = "sha256-YyLdcnlDYXJR0xorLEjFv/AHtOpFngK/cbaTSanw514=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    requests
-    sseclient-py
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    mock
-    requests-mock
-  ];
-
-  pythonImportsCheck = [ "pyarlo" ];
-
-  meta = {
-    description = "Python library to work with Netgear Arlo cameras";
-    homepage = "https://github.com/tchellomello/python-arlo";
-    changelog = "https://github.com/tchellomello/python-arlo/releases/tag/${finalattrs.src.tag}";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4775af4e7197..7b27eda696c7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -641,6 +641,7 @@ mapAliases {
   py-zabbix = throw "'py-zabbix' was removed because Home Assistant now uses 'zabbix-utils'"; # added 2026-12-24
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
   pyacaia-async = throw "'pyacaia-async' has been renamed to/replaced by 'aioacaia'"; # added 2026-08-26
+  pyarlo = throw "'pyarlo' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
   pybox2d = box2d; # added 2026-11-25
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3af2403714a5..a089665470e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14780,8 +14780,6 @@ self: super: with self; {
 
   pyaqvify = callPackage ../development/python-modules/pyaqvify { };
 
-  pyarlo = callPackage ../development/python-modules/pyarlo { };
-
   pyarr = callPackage ../development/python-modules/pyarr { };
 
   pyarrow = callPackage ../development/python-modules/pyarrow { inherit (pkgs) arrow-cpp cmake; };
