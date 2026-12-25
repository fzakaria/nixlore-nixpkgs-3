From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.garminconnect-aio: drop
Date: Fri, 25 Dec 2026 01:11:03 +0000
Message-ID: <607097.patch.7162b987b0d7@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/7162b987b0d7c4042d93a3fd9f784497b89409dd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../garminconnect-aio/default.nix             | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/garminconnect-aio/default.nix

diff --git a/pkgs/development/python-modules/garminconnect-aio/default.nix b/pkgs/development/python-modules/garminconnect-aio/default.nix
deleted file mode 100644
index 906009976698..000000000000
--- a/pkgs/development/python-modules/garminconnect-aio/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  aiohttp,
-  brotlipy,
-  buildPythonPackage,
-  fetchFromGitHub,
-  yarl,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "garminconnect-aio";
-  version = "0.1.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "cyberjunky";
-    repo = "python-garminconnect-aio";
-    tag = finalAttrs.version;
-    hash = "sha256-GWY2kTG2D+wOJqM/22pNV5rLvWjAd4jxVGlHBou/T2g=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiohttp
-    brotlipy
-    yarl
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "garminconnect_aio" ];
-
-  meta = {
-    description = "Python module to interact with Garmin Connect";
-    homepage = "https://github.com/cyberjunky/python-garminconnect-aio";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d0326a2e310b..f6fdf18f17c8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -345,6 +345,7 @@ mapAliases {
   frida-python = frida; # added 2026-11-26
   fuse = throw "'fuse-python' was removed, because it is stuck on the old, unmaintained fuse 2.x"; # Added 2026-05-30
   fvs = throw "'fvs' has been removed due to being unused"; # Added 2026-05-23
+  garminconnect-aio = throw "'garminconnect-aio' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   garth = throw "'garth' was removed because Garmin changed its authentication flow, breaking new logins, and upstream is no longer maintained. See https://github.com/matin/garth#readme"; # Added 2026-11-09
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8a83e478ec1..08e95c9a5611 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6765,8 +6765,6 @@ self: super: with self; {
 
   garminconnect = callPackage ../development/python-modules/garminconnect { };
 
-  garminconnect-aio = callPackage ../development/python-modules/garminconnect-aio { };
-
   gassist-text = callPackage ../development/python-modules/gassist-text { };
 
   gast = callPackage ../development/python-modules/gast { };
