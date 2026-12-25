From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.py-zabbix: drop
Date: Fri, 25 Dec 2026 01:11:23 +0000
Message-ID: <607097.patch.84d9a272bcd9@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/84d9a272bcd924ff3eb1936043c920019aa764e1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-zabbix/default.nix      | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/py-zabbix/default.nix

diff --git a/pkgs/development/python-modules/py-zabbix/default.nix b/pkgs/development/python-modules/py-zabbix/default.nix
deleted file mode 100644
index 4fe618afc9ca..000000000000
--- a/pkgs/development/python-modules/py-zabbix/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  pytestCheckHook,
-  pythonAtLeast,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "py-zabbix";
-  version = "1.1.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "adubkov";
-    repo = "py-zabbix";
-    tag = version;
-    hash = "sha256-aPQc188pszfDQvNtsGYlRLHS5CG5VyqptSoe4/GJVvE=";
-  };
-
-  patches = [
-    # Remove Python2 comp, https://github.com/adubkov/py-zabbix/pull/154
-    (fetchpatch {
-      name = "no-more-py2.patch";
-      url = "https://github.com/adubkov/py-zabbix/commit/8deedb860f52870fbeacc54a40341520702341e2.patch";
-      hash = "sha256-Af7pnCZIObC0ZQLaamBK1pTAVAFs/Mh7+og5jAKqk4s=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "pyzabbix" ];
-
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [
-    # AttributeError: 'RawConfigParser' object has no attribute 'readfp'
-    "config"
-  ];
-
-  meta = {
-    description = "Python module to interact with Zabbix";
-    homepage = "https://github.com/adubkov/py-zabbix";
-    changelog = "https://github.com/adubkov/py-zabbix/releases/tag/${version}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 442be2aba1ce..4775af4e7197 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -638,6 +638,7 @@ mapAliases {
   py-libzfs = libzfs; # added 2026-11-16
   py-multiaddr = multiaddr; # added 2026-06-27
   py-scrypt = scrypt; # added 2025-08-07
+  py-zabbix = throw "'py-zabbix' was removed because Home Assistant now uses 'zabbix-utils'"; # added 2026-12-24
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
   pyacaia-async = throw "'pyacaia-async' has been renamed to/replaced by 'aioacaia'"; # added 2026-08-26
   pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87ab0a89d6f8..3af2403714a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14687,8 +14687,6 @@ self: super: with self; {
 
   py-vapid = callPackage ../development/python-modules/py-vapid { };
 
-  py-zabbix = callPackage ../development/python-modules/py-zabbix { };
-
   py2bit = callPackage ../development/python-modules/py2bit { };
 
   py2vega = callPackage ../development/python-modules/py2vega { };
