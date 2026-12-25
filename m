From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.wazeroutecalculator: drop
Date: Fri, 25 Dec 2026 01:12:08 +0000
Message-ID: <607097.patch.543d2526e0bc@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/543d2526e0bc300c10cb182c69201e7f02598642
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wazeroutecalculator/default.nix           | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wazeroutecalculator/default.nix

diff --git a/pkgs/development/python-modules/wazeroutecalculator/default.nix b/pkgs/development/python-modules/wazeroutecalculator/default.nix
deleted file mode 100644
index e7ddfa028e05..000000000000
--- a/pkgs/development/python-modules/wazeroutecalculator/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "wazeroutecalculator";
-  version = "0.16";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-tJip0tSlwr7a5UVH77dAPNHag4v1JShU1vHA9xKhbwg=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # there are no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "WazeRouteCalculator" ];
-
-  meta = {
-    description = "Calculate actual route time and distance with Waze API";
-    homepage = "https://github.com/kovacsbalu/WazeRouteCalculator";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 662cfe2684f9..2e4cfe18efe7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -998,6 +998,7 @@ mapAliases {
   waqiasync = throw "'waqiasync' was removed because Home Assistant now uses 'aiowaqi'"; # added 2026-12-24
   warrant = throw "'warrant' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
+  wazeroutecalculator = throw "'wazeroutecalculator' was removed because Home Assistant now uses 'pywaze'"; # added 2026-12-24
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
   whois = throw "'whois' has been removed because it is no longer supported upstream. Consider using whoisdomain instead."; # Added 2026-11-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fae2169c54b8..fd5331307a2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22876,8 +22876,6 @@ self: super: with self; {
 
   waymax = callPackage ../development/python-modules/waymax { };
 
-  wazeroutecalculator = callPackage ../development/python-modules/wazeroutecalculator { };
-
   wcag-contrast-ratio = callPackage ../development/python-modules/wcag-contrast-ratio { };
 
   wcmatch = callPackage ../development/python-modules/wcmatch { };
