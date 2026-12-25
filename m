From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.pyoppleio: drop
Date: Fri, 25 Dec 2026 01:11:35 +0000
Message-ID: <607097.patch.8d5e18ad72a5@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/8d5e18ad72a570fc3586f45e059351e9d9765d35
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyoppleio/default.nix      | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyoppleio/default.nix

diff --git a/pkgs/development/python-modules/pyoppleio/default.nix b/pkgs/development/python-modules/pyoppleio/default.nix
deleted file mode 100644
index 8cc71b12fba1..000000000000
--- a/pkgs/development/python-modules/pyoppleio/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  crc16,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyoppleio";
-  version = "1.0.7";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-S1w3pPqhX903kkXUq9ALz0+zRvNGOimLughRRVKjV8E=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ crc16 ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyoppleio" ];
-
-  meta = {
-    description = "Library for interacting with OPPLE lights";
-    homepage = "https://github.com/jedmeng/python-oppleio";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "oppleio";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9e1b5af28766..a8a0242cd86c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -695,6 +695,7 @@ mapAliases {
   pynut2 = throw "'pynut2' was removed because Home Assistant now uses 'aionut'"; # added 2026-12-24
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
   pyopnsense = throw "'pyopnsense' was removed because Home Assistant now uses 'aiopnsense'"; # added 2026-12-24
+  pyoppleio = throw "'pyoppleio' was removed because Home Assistant now uses 'pyoppleio-legacy'"; # added 2026-12-24
   pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
   pyosohotwaterapi = throw "'pyosohotwaterapi' has been renamed to 'pyosoenergyapi'"; # Added 2026-09-29
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e86a5628fcd5..d86bad6628cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16070,8 +16070,6 @@ self: super: with self; {
 
   pyopenweathermap = callPackage ../development/python-modules/pyopenweathermap { };
 
-  pyoppleio = callPackage ../development/python-modules/pyoppleio { };
-
   pyoppleio-legacy = callPackage ../development/python-modules/pyoppleio-legacy { };
 
   pyoprf = callPackage ../development/python-modules/pyoprf { };
