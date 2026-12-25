From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.openevsewifi: drop
Date: Fri, 25 Dec 2026 01:11:18 +0000
Message-ID: <607097.patch.cdd46c8e6628@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/cdd46c8e66283ccfeb85e32de0d4375d55a9f1d0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openevsewifi/default.nix   | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/openevsewifi/default.nix

diff --git a/pkgs/development/python-modules/openevsewifi/default.nix b/pkgs/development/python-modules/openevsewifi/default.nix
deleted file mode 100644
index 6b2fdafb20c4..000000000000
--- a/pkgs/development/python-modules/openevsewifi/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  deprecated,
-  fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
-  pytestCheckHook,
-  pytest-cov-stub,
-  requests,
-  requests-mock,
-}:
-
-buildPythonPackage rec {
-  pname = "openevsewifi";
-  version = "1.1.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "miniconfig";
-    repo = "python-openevse-wifi";
-    rev = "v${version}";
-    hash = "sha256-7+BC5WG0JoyHNjgsoJBQRVDpmdXMJCV4bMf6pIaS5qo=";
-  };
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [
-    deprecated
-    requests
-  ];
-
-  nativeCheckInputs = [
-    requests-mock
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  patches = [
-    # Switch to poetry-core, https://github.com/miniconfig/python-openevse-wifi/pull/31
-    (fetchpatch {
-      name = "switch-to-poetry-core.patch";
-      url = "https://github.com/miniconfig/python-openevse-wifi/commit/1083868dd9f39a8ad7bb17f02cea1b8458e5b82d.patch";
-      hash = "sha256-XGeyi/PchBju1ICgL/ZCDGCbWwIJmLAcHuKaj+kDsI0=";
-    })
-  ];
-
-  pythonImportsCheck = [ "openevsewifi" ];
-
-  meta = {
-    description = "Module for communicating with the wifi module from OpenEVSE";
-    homepage = "https://github.com/miniconfig/python-openevse-wifi";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a7a30392ac85..f5a0105bd815 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -567,6 +567,7 @@ mapAliases {
   openbabel-bindings = openbabel; # added 2025-09-17
   openccu-loom-types = throw "'openccu-loom-types' was removed because its content now ships inside 'openccu-loom-client'"; # added 2026-09-06
   opencensus-ext-azure = throw "'opencensus-ext-azure' was removed because it was broken and archived upstream."; # added 2026-10-30
+  openevsewifi = throw "'openevsewifi' was removed because Home Assistant now uses 'python-openevse-http'"; # added 2026-12-24
   openslide = openslide-python; # added 2026-10-01;
   opsdroid-get-image-size = throw "'opsdroid-get-image-size'' has been removed due to its only consumer 'opsdroid' no longer requiring it"; # Added 2026-12-12
   opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ae8e74db3d3..e19ccb8fe565 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12910,8 +12910,6 @@ self: super: with self; {
 
   openerz-api = callPackage ../development/python-modules/openerz-api { };
 
-  openevsewifi = callPackage ../development/python-modules/openevsewifi { };
-
   openexr = callPackage ../development/python-modules/openexr { };
 
   openfga-sdk = callPackage ../development/python-modules/openfga-sdk { };
