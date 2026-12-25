From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.aiolifx-effects: drop
Date: Fri, 25 Dec 2026 01:10:36 +0000
Message-ID: <607097.patch.f11e37151eb3@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/f11e37151eb396ffa4f3fd70c8837aa2448b1c1e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiolifx-effects/default.nix               | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiolifx-effects/default.nix

diff --git a/pkgs/development/python-modules/aiolifx-effects/default.nix b/pkgs/development/python-modules/aiolifx-effects/default.nix
deleted file mode 100644
index ad3960957ae4..000000000000
--- a/pkgs/development/python-modules/aiolifx-effects/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-  aiolifx,
-}:
-
-buildPythonPackage rec {
-  pname = "aiolifx-effects";
-  version = "0.3.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "aiolifx_effects";
-    hash = "sha256-Mhxs5PNr2W9ych56WYUZTEGck4HVTQfkil3S3zHv6Qc=";
-  };
-
-  propagatedBuildInputs = [ aiolifx ];
-
-  # tests are not implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "aiolifx_effects" ];
-
-  meta = {
-    changelog = "https://github.com/amelchio/aiolifx_effects/releases/tag/v${version}";
-    description = "Light effects (pulse, colorloop ...) for LIFX lights running on aiolifx";
-    homepage = "https://github.com/amelchio/aiolifx_effects";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ netixx ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 231c7cabf889..93b77c4144ac 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -87,6 +87,7 @@ mapAliases {
   aiohttp-wsgi = throw "'aiohttp-wsgi' was removed because 'homematicip' no longer depends on it"; # added 2026-12-24
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiolifx-connection = throw "'aiolifx-connection' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
+  aiolifx-effects = throw "'aiolifx-effects' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e0ecfcf5c31..e54f9fbf643d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -434,8 +434,6 @@ self: super: with self; {
 
   aiolifx = callPackage ../development/python-modules/aiolifx { };
 
-  aiolifx-effects = callPackage ../development/python-modules/aiolifx-effects { };
-
   aiolifx-themes = callPackage ../development/python-modules/aiolifx-themes { };
 
   aiolimiter = callPackage ../development/python-modules/aiolimiter { };
