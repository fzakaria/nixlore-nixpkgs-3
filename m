From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.pyopnsense: drop
Date: Fri, 25 Dec 2026 01:11:34 +0000
Message-ID: <607097.patch.f46b9bf6ee4c@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/f46b9bf6ee4c74d6b6b1edee2600cd8bf8202d4d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopnsense/default.nix     | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyopnsense/default.nix

diff --git a/pkgs/development/python-modules/pyopnsense/default.nix b/pkgs/development/python-modules/pyopnsense/default.nix
deleted file mode 100644
index ffd2409b8bf8..000000000000
--- a/pkgs/development/python-modules/pyopnsense/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  fixtures,
-  mock,
-  pbr,
-  pytestCheckHook,
-  requests,
-  testtools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyopnsense";
-  version = "0.4.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3DKlVrOtMa55gTu557pgojRpdgrO5pEZ3L+9gKoW9yg=";
-  };
-
-  build-system = [ pbr ];
-
-  dependencies = [
-    requests
-  ];
-
-  nativeCheckInputs = [
-    fixtures
-    mock
-    pytestCheckHook
-    testtools
-  ];
-
-  pythonImportsCheck = [ "pyopnsense" ];
-
-  meta = {
-    description = "Python client for the OPNsense API";
-    homepage = "https://github.com/mtreinish/pyopnsense";
-    changelog = "https://github.com/mtreinish/pyopnsense/releases/tag/${version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 95dc278ac503..9e1b5af28766 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -694,6 +694,7 @@ mapAliases {
   pynslookup = throw "'pynslookup' has been renamed to 'nslookup'"; # Added 2026-08-10
   pynut2 = throw "'pynut2' was removed because Home Assistant now uses 'aionut'"; # added 2026-12-24
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
+  pyopnsense = throw "'pyopnsense' was removed because Home Assistant now uses 'aiopnsense'"; # added 2026-12-24
   pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
   pyosohotwaterapi = throw "'pyosohotwaterapi' has been renamed to 'pyosoenergyapi'"; # Added 2026-09-29
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfc9a365aec5..e86a5628fcd5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16070,8 +16070,6 @@ self: super: with self; {
 
   pyopenweathermap = callPackage ../development/python-modules/pyopenweathermap { };
 
-  pyopnsense = callPackage ../development/python-modules/pyopnsense { };
-
   pyoppleio = callPackage ../development/python-modules/pyoppleio { };
 
   pyoppleio-legacy = callPackage ../development/python-modules/pyoppleio-legacy { };
