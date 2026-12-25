From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.fiblary3-fork: drop
Date: Fri, 25 Dec 2026 01:10:59 +0000
Message-ID: <607097.patch.df26ac96fdf9@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/df26ac96fdf9f44d629711f219f6888e6e32c531
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fiblary3-fork/default.nix  | 51 -------------------
 .../update-component-packages.py              |  1 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fiblary3-fork/default.nix

diff --git a/pkgs/development/python-modules/fiblary3-fork/default.nix b/pkgs/development/python-modules/fiblary3-fork/default.nix
deleted file mode 100644
index d942fd0d2822..000000000000
--- a/pkgs/development/python-modules/fiblary3-fork/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  fixtures,
-  jsonpatch,
-  netaddr,
-  prettytable,
-  python-dateutil,
-  pytestCheckHook,
-  requests,
-  requests-mock,
-  six,
-  testtools,
-}:
-
-buildPythonPackage rec {
-  pname = "fiblary3-fork";
-  version = "0.1.12";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-4Ou62WKmMqnllwXczHFxCOX07126F3WcHruJ/g7EPAA=";
-  };
-
-  propagatedBuildInputs = [
-    jsonpatch
-    netaddr
-    prettytable
-    python-dateutil
-    requests
-    six
-  ];
-
-  nativeCheckInputs = [
-    fixtures
-    pytestCheckHook
-    requests-mock
-    testtools
-  ];
-
-  pythonImportsCheck = [ "fiblary3" ];
-
-  meta = {
-    homepage = "https://github.com/graham33/fiblary";
-    description = "Fibaro Home Center API Python Library";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ graham33 ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index 0c5a36ac5cf8..a8f15b7796f8 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -41,7 +41,6 @@ PKG_SET = "home-assistant.python3Packages"
 PKG_PREFERENCES = {
     "anthropic": "anthropic",
     "av": "av",
-    "fiblary3": "fiblary3-fork",  # https://github.com/home-assistant/core/issues/66466
     "fints": "fints",
     "HAP-python": "hap-python",
     "ha-av": "av",
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ab33f01e80e7..c54780bcb0f3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -309,6 +309,7 @@ mapAliases {
   fb-re2 = throw "fb-re2 has been removed since it is unmaintained upstream, consider google-re2 instead"; # added 2025-10-18
   fenics = throw "fenics has been removed, use fenics-dolfinx instead"; # added 2025-08-07
   fhir-py = fhirpy; # added 2026-10-13
+  fiblary3-fork = throw "'fiblary3-fork' was removed because Home Assistant now uses 'pyfibaro'"; # added 2026-12-24
   filebrowser_safe = throw "'filebrowser_safe' has been renamed to/replaced by 'filebrowser-safe'"; # Converted to throw 2025-10-29
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bdbc7ee345b..ba383e1e3e14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6181,8 +6181,6 @@ self: super: with self; {
 
   fhirpy = callPackage ../development/python-modules/fhirpy { };
 
-  fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
-
   fica = callPackage ../development/python-modules/fica { };
 
   fickling = callPackage ../development/python-modules/fickling { };
