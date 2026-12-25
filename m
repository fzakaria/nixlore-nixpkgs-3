From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.geojson-client: drop
Date: Fri, 25 Dec 2026 01:11:04 +0000
Message-ID: <607097.patch.fe27eea86efd@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/fe27eea86efdc3b15e0eb6060fd5641dbde760d1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geojson-client/default.nix | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/geojson-client/default.nix

diff --git a/pkgs/development/python-modules/geojson-client/default.nix b/pkgs/development/python-modules/geojson-client/default.nix
deleted file mode 100644
index 95c68b5e36bc..000000000000
--- a/pkgs/development/python-modules/geojson-client/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  geojson,
-  haversine,
-  pytz,
-  requests,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "geojson-client";
-  version = "0.8";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "exxamalte";
-    repo = "python-geojson-client";
-    tag = "v${version}";
-    hash = "sha256-nzM5P1ww6yWM3e2v3hRw0ECoYmRPhTs0Q7Wwicl+IpU=";
-  };
-
-  propagatedBuildInputs = [
-    geojson
-    haversine
-    pytz
-    requests
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "geojson_client" ];
-
-  meta = {
-    description = "Python module for convenient access to GeoJSON feeds";
-    homepage = "https://github.com/exxamalte/python-geojson-client";
-    changelog = "https://github.com/exxamalte/python-geojson-client/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f6fdf18f17c8..7ba76d8af006 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -349,6 +349,7 @@ mapAliases {
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   garth = throw "'garth' was removed because Garmin changed its authentication flow, breaking new logins, and upstream is no longer maintained. See https://github.com/matin/garth#readme"; # Added 2026-11-09
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
+  geojson-client = throw "'geojson-client' was removed because Home Assistant now uses 'aio-geojson-usgs-earthquakes'"; # added 2026-12-24
   gepetto-gui = throw "'gepetto-gui' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08e95c9a5611..cbf8789327f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6895,8 +6895,6 @@ self: super: with self; {
 
   geojson = callPackage ../development/python-modules/geojson { };
 
-  geojson-client = callPackage ../development/python-modules/geojson-client { };
-
   geojson-pydantic = callPackage ../development/python-modules/geojson-pydantic { };
 
   geomet = callPackage ../development/python-modules/geomet { };
