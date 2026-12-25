From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.schiene: drop
Date: Fri, 25 Dec 2026 01:11:53 +0000
Message-ID: <607097.patch.11b342c1bbe7@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/11b342c1bbe78f8d653ee8f07c62faa8150247c6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schiene/default.nix        | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/schiene/default.nix

diff --git a/pkgs/development/python-modules/schiene/default.nix b/pkgs/development/python-modules/schiene/default.nix
deleted file mode 100644
index 2c3483ac0e95..000000000000
--- a/pkgs/development/python-modules/schiene/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  beautifulsoup4,
-  buildPythonPackage,
-  fetchPypi,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "schiene";
-  version = "0.26";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sCaVrHqQZwAZDXIjh4Rg9ZT/EQSbrOPdSyT8oofCsmA=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    beautifulsoup4
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "schiene" ];
-
-  meta = {
-    description = "Python library for interacting with Bahn.de";
-    homepage = "https://github.com/kennell/schiene";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5eb4c6158dae..e24d7fe82d54 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -852,6 +852,7 @@ mapAliases {
   sane = python-sane; # added 2026-12-16
   sapi-python-client = throw "'sapi-python-client' has been renamed to/replaced by 'kbcstorage'"; # Converted to throw 2025-10-29
   schemainspect = throw "schemainspect has been removed because it has transitively been marked broken since May 2024, and is unmaintained upstream."; # Added 2025-10-11
+  schiene = throw "'schiene' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   scikitimage = throw "'scikitimage' has been renamed to/replaced by 'scikit-image'"; # Converted to throw 2025-10-29
   scikitlearn = throw "'scikitlearn' has been renamed to/replaced by 'scikit-learn'"; # Converted to throw 2025-10-29
   scrapy-fake-useragent = throw "scrapy-fake-useragent has been removed because it is incompatible with scrapy >= 2.14"; # Added 2026-01-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1ae8fe6860d..77a8dc7c97af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18994,8 +18994,6 @@ self: super: with self; {
 
   schemdraw = callPackage ../development/python-modules/schemdraw { };
 
-  schiene = callPackage ../development/python-modules/schiene { };
-
   scholarly = callPackage ../development/python-modules/scholarly { };
 
   schwifty = callPackage ../development/python-modules/schwifty { };
