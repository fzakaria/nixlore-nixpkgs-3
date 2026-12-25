From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.fitbit-web-api: drop
Date: Fri, 25 Dec 2026 01:11:02 +0000
Message-ID: <607097.patch.b33316fd5f9f@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/b33316fd5f9f5e39208a54d1019ac3676d0b4a30
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fitbit-web-api/default.nix | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fitbit-web-api/default.nix

diff --git a/pkgs/development/python-modules/fitbit-web-api/default.nix b/pkgs/development/python-modules/fitbit-web-api/default.nix
deleted file mode 100644
index a5bc5ca0e787..000000000000
--- a/pkgs/development/python-modules/fitbit-web-api/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  aiohttp,
-  aiohttp-retry,
-  pydantic,
-  pytest-aiohttp,
-  pytestCheckHook,
-  python-dateutil,
-  typing-extensions,
-  urllib3,
-}:
-
-buildPythonPackage rec {
-  pname = "fitbit-web-api";
-  version = "2.15.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "allenporter";
-    repo = "fitbit-web-api";
-    tag = "v${version}";
-    hash = "sha256-1XqUhQQRTlEOIbZGzRx9CvJVAE50Enu+4fQXpOgNPdA=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    aiohttp
-    aiohttp-retry
-    pydantic
-    python-dateutil
-    typing-extensions
-    urllib3
-  ];
-
-  pythonImportsCheck = [ "fitbit_web_api" ];
-
-  nativeCheckInputs = [
-    pytest-aiohttp
-    pytestCheckHook
-  ];
-
-  meta = {
-    changelog = "https://github.com/allenporter/fitbit-web-api/blob/${src.tag}/CHANGELOG.md";
-    description = "Access data from Fitbit activity trackers, Aria scale, and manually entered logs";
-    homepage = "https://github.com/allenporter/fitbit-web-api";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d7231c3d953a..d0326a2e310b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -315,6 +315,7 @@ mapAliases {
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
   firetv = throw "'firetv' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   fitbit = throw "'fitbit' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  fitbit-web-api = throw "'fitbit-web-api' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   flake8-future-import = throw "'flake8-future-import' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   flashinfer = warnAlias "'flashinfer' has been renamed to 'flashinfer-python'" flashinfer-python; # Added 2026-08-13
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f3545775289..f8a83e478ec1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6271,8 +6271,6 @@ self: super: with self; {
 
   fissix = callPackage ../development/python-modules/fissix { };
 
-  fitbit-web-api = callPackage ../development/python-modules/fitbit-web-api { };
-
   fitdecode = callPackage ../development/python-modules/fitdecode { };
 
   fitfile = callPackage ../development/python-modules/fitfile { };
