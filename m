From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.pyasuswrt: drop
Date: Fri, 25 Dec 2026 01:11:25 +0000
Message-ID: <607097.patch.d57899733708@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/d5789973370867186c341f8e807568ed47661a00
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyasuswrt/default.nix      | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyasuswrt/default.nix

diff --git a/pkgs/development/python-modules/pyasuswrt/default.nix b/pkgs/development/python-modules/pyasuswrt/default.nix
deleted file mode 100644
index dc415a846565..000000000000
--- a/pkgs/development/python-modules/pyasuswrt/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyasuswrt";
-  version = "0.1.21";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ollo69";
-    repo = "pyasuswrt";
-    tag = "v${version}";
-    hash = "sha256-kg475AWmc0i/W4dBg8jFmNyz3V67xjvzPkSlS09/9Oc=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  # Tests require physical hardware
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyasuswrt" ];
-
-  meta = {
-    description = "Library for communication with ASUSWRT routers via HTTP";
-    homepage = "https://github.com/ollo69/pyasuswrt";
-    changelog = "https://github.com/ollo69/pyasuswrt/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7b27eda696c7..05ab1445e807 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -642,6 +642,7 @@ mapAliases {
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
   pyacaia-async = throw "'pyacaia-async' has been renamed to/replaced by 'aioacaia'"; # added 2026-08-26
   pyarlo = throw "'pyarlo' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  pyasuswrt = throw "'pyasuswrt' was removed because Home Assistant now uses 'aioasuswrt' and 'asusrouter'"; # added 2026-12-24
   pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
   pybox2d = box2d; # added 2026-11-25
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a089665470e9..c76ab5a00d38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14796,8 +14796,6 @@ self: super: with self; {
 
   pyasn1-modules = callPackage ../development/python-modules/pyasn1-modules { };
 
-  pyasuswrt = callPackage ../development/python-modules/pyasuswrt { };
-
   pyasynchat = callPackage ../development/python-modules/pyasynchat { };
 
   pyasyncialarm = callPackage ../development/python-modules/pyasyncialarm { };
