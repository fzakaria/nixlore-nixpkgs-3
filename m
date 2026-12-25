From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.envoy-reader: drop
Date: Fri, 25 Dec 2026 01:10:58 +0000
Message-ID: <607097.patch.9de9124ac06c@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/9de9124ac06c91122a98ddb99788a5eb615d6874
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/envoy-reader/default.nix   | 59 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/development/python-modules/envoy-reader/default.nix

diff --git a/pkgs/development/python-modules/envoy-reader/default.nix b/pkgs/development/python-modules/envoy-reader/default.nix
deleted file mode 100644
index e43ccdd4728a..000000000000
--- a/pkgs/development/python-modules/envoy-reader/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  beautifulsoup4,
-  buildPythonPackage,
-  envoy-utils,
-  fetchFromGitHub,
-  setuptools,
-  httpx,
-  pyjwt,
-  pytest-asyncio,
-  pytestCheckHook,
-  pytest-raises,
-  respx,
-}:
-
-buildPythonPackage rec {
-  pname = "envoy-reader";
-  version = "0.21.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jesserizzo";
-    repo = "envoy_reader";
-    rev = version;
-    hash = "sha256-aIpZ4ln4L57HwK8H0FqsyNnXosnAp3ingrJI6/MPS90=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    beautifulsoup4
-    envoy-utils
-    httpx
-    pyjwt
-  ];
-
-  nativeCheckInputs = [
-    pytest-raises
-    pytest-asyncio
-    pytestCheckHook
-    respx
-  ];
-
-  pythonRelaxDeps = [ "pyjwt" ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "pytest-runner>=5.2" ""
-  '';
-
-  pythonImportsCheck = [ "envoy_reader" ];
-
-  meta = {
-    description = "Python module to read from Enphase Envoy units";
-    homepage = "https://github.com/jesserizzo/envoy_reader";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fd66f8fd1cff..ab33f01e80e7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -290,6 +290,7 @@ mapAliases {
   email_validator = throw "'email_validator' has been renamed to/replaced by 'email-validator'"; # Converted to throw 2025-10-29
   emailthreads = throw "'emailthreads' has been removed because the upstream repository was archived in 2024"; # Added 2026-04-09
   enocean = throw "'enocean' was removed because Home Assistant switched to 'enocean-async'"; # added 2026-03-31
+  envoy-reader = throw "'envoy-reader' was removed because Home Assistant now uses 'pyenphase'"; # added 2026-12-24
   eris = throw "eris has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   esig = throw "'esig' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-27
   et_xmlfile = throw "'et_xmlfile' has been renamed to/replaced by 'et-xmlfile'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1b3fab41aa8..3bdbc7ee345b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5707,8 +5707,6 @@ self: super: with self; {
 
   envoy-data-plane = callPackage ../development/python-modules/envoy-data-plane { };
 
-  envoy-reader = callPackage ../development/python-modules/envoy-reader { };
-
   envoy-utils = callPackage ../development/python-modules/envoy-utils { };
 
   envs = callPackage ../development/python-modules/envs { };
