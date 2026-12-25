From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.aionanoleaf: drop
Date: Fri, 25 Dec 2026 01:10:38 +0000
Message-ID: <607097.patch.c0305fdd9481@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/c0305fdd94814fb45dd68f6926e87b5a9c747ae0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aionanoleaf/default.nix    | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aionanoleaf/default.nix

diff --git a/pkgs/development/python-modules/aionanoleaf/default.nix b/pkgs/development/python-modules/aionanoleaf/default.nix
deleted file mode 100644
index d00cc515f233..000000000000
--- a/pkgs/development/python-modules/aionanoleaf/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "aionanoleaf";
-  version = "0.2.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "milanmeu";
-    repo = "aionanoleaf";
-    tag = "v${version}";
-    hash = "sha256-f0TyXhuAzI0s0n6sXH9mKWA4nad2YchZkQ0+jw/Bmv0=";
-  };
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "aionanoleaf" ];
-
-  meta = {
-    description = "Python wrapper for the Nanoleaf API";
-    homepage = "https://github.com/milanmeu/aionanoleaf";
-    changelog = "https://github.com/milanmeu/aionanoleaf/releases/tag/v${version}";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 23cc8a946f06..82ee792d991b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -89,6 +89,7 @@ mapAliases {
   aiolifx-connection = throw "'aiolifx-connection' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiolifx-effects = throw "'aiolifx-effects' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiolifx-themes = throw "'aiolifx-themes' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
+  aionanoleaf = throw "'aionanoleaf' was removed because Home Assistant now uses 'aionanoleaf2'"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8cc9db9a2d0..59efc760ff80 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -460,8 +460,6 @@ self: super: with self; {
 
   aiomysql = callPackage ../development/python-modules/aiomysql { };
 
-  aionanoleaf = callPackage ../development/python-modules/aionanoleaf { };
-
   aionanoleaf2 = callPackage ../development/python-modules/aionanoleaf2 { };
 
   aionatureremo = callPackage ../development/python-modules/aionatureremo { };
