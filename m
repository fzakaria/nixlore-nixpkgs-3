From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.oru: drop
Date: Fri, 25 Dec 2026 01:11:19 +0000
Message-ID: <607097.patch.2e9dd7aa0e46@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/2e9dd7aa0e4620e3a615e6c6956f2a5e30f0cc8d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oru/default.nix            | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/oru/default.nix

diff --git a/pkgs/development/python-modules/oru/default.nix b/pkgs/development/python-modules/oru/default.nix
deleted file mode 100644
index e655ea33481b..000000000000
--- a/pkgs/development/python-modules/oru/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pyotp,
-  pyppeteer,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "oru";
-  version = "0.2.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-wLD1v98Ez5rexQEvtR7XBiY40I8Lb2X9WzU9kcE5iVY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pyotp
-    pyppeteer
-    requests
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "oru" ];
-
-  meta = {
-    description = "Python client for Orange and Rockland Utility smart energy meters";
-    homepage = "https://github.com/bvlaicu/oru";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f5a0105bd815..d2381a673601 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -576,6 +576,7 @@ mapAliases {
   orange-widgets-base = throw "'orange-widgets-base' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orderedset = throw "orderedset has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
+  oru = throw "'oru' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   otr = warnAlias "otr has been renamed to python3-otr" python3-otr; # Added 2026-07-26
   ots-python = opentype-sanitizer; # added 2026-12-15
   paho-mqtt_1 = throw "'paho-mqtt_1' has been removed, as it was unused"; # Added 2026-11-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e19ccb8fe565..f9d2caf06d32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13233,8 +13233,6 @@ self: super: with self; {
     or-tools = pkgs.or-tools.override { python3 = self.python; };
   };
 
-  oru = callPackage ../development/python-modules/oru { };
-
   orvibo = callPackage ../development/python-modules/orvibo { };
 
   oryx = callPackage ../development/python-modules/oryx { };
