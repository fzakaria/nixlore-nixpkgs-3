From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.pynut2: drop
Date: Fri, 25 Dec 2026 01:11:33 +0000
Message-ID: <607097.patch.2ed3cdd39224@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/2ed3cdd39224fa2e38576fe803a5a8b5cfda5aac
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynut2/default.nix         | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pynut2/default.nix

diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
deleted file mode 100644
index 05d865c4f381..000000000000
--- a/pkgs/development/python-modules/pynut2/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-  standard-telnetlib,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pynut2";
-  version = "2.1.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mezz64";
-    repo = "python-nut2";
-    rev = version;
-    hash = "sha256-Hd4WpPp9AtPMNozyeN2p/Rs2DwxUa6DH4c81m12w59E=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    requests
-    standard-telnetlib
-  ];
-
-  pythonImportsCheck = [ "pynut2.nut2" ];
-
-  # tests are unmaintained and broken
-  doCheck = false;
-
-  meta = {
-    description = "API overhaul of PyNUT, a Python library to allow communication with NUT (Network UPS Tools) servers";
-    homepage = "https://github.com/mezz64/python-nut2";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.luker ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8f738660694b..95dc278ac503 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -692,6 +692,7 @@ mapAliases {
   pynello = throw "'pynello' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pynotifier = py-notifier; # Added 2026-07-27
   pynslookup = throw "'pynslookup' has been renamed to 'nslookup'"; # Added 2026-08-10
+  pynut2 = throw "'pynut2' was removed because Home Assistant now uses 'aionut'"; # added 2026-12-24
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
   pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
   pyosohotwaterapi = throw "'pyosohotwaterapi' has been renamed to 'pyosoenergyapi'"; # Added 2026-09-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 107c6ed045f8..cfc9a365aec5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15962,8 +15962,6 @@ self: super: with self; {
 
   pynuki = callPackage ../development/python-modules/pynuki { };
 
-  pynut2 = callPackage ../development/python-modules/pynut2 { };
-
   pynvim = callPackage ../development/python-modules/pynvim { };
 
   pynvim-pp = callPackage ../development/python-modules/pynvim-pp { };
