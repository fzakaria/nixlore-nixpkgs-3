From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.pysonos: drop
Date: Fri, 25 Dec 2026 01:11:36 +0000
Message-ID: <607097.patch.ad60520c054c@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/ad60520c054c0cd3d9cbe1172672fa22353a8ec4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysonos/default.nix        | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pysonos/default.nix

diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
deleted file mode 100644
index 5e06250f4761..000000000000
--- a/pkgs/development/python-modules/pysonos/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  isPy3k,
-  xmltodict,
-  ifaddr,
-  requests,
-
-  # Test dependencies
-  pytestCheckHook,
-  mock,
-  requests-mock,
-}:
-
-buildPythonPackage rec {
-  pname = "pysonos";
-  version = "0.0.54";
-  format = "setuptools";
-
-  disabled = !isPy3k;
-
-  # pypi package is missing test fixtures
-  src = fetchFromGitHub {
-    owner = "amelchio";
-    repo = "pysonos";
-    rev = "v${version}";
-    hash = "sha256-gBOknYHL5nQWFVhCbLN0Ah+1fovcNY4P2myryZnUadk=";
-  };
-
-  propagatedBuildInputs = [
-    ifaddr
-    requests
-    xmltodict
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    mock
-    requests-mock
-  ];
-
-  disabledTests = [
-    "test_desc_from_uri" # test requires network access
-  ];
-
-  meta = {
-    description = "SoCo fork with fixes for Home Assistant";
-    homepage = "https://github.com/amelchio/pysonos";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ juaningan ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a8a0242cd86c..2e3d5b55e2be 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -733,6 +733,7 @@ mapAliases {
   pySmartDL = throw "'pySmartDL' has been renamed to/replaced by 'pysmartdl'"; # Converted to throw 2025-10-29
   pysmi-lextudio = throw "'pysmi-lextudio' has been renamed to/replaced by 'pysmi'"; # Converted to throw 2025-10-29
   pysnmp-lextudio = throw "'pysnmp-lextudio' has been renamed to/replaced by 'pysnmp'"; # Converted to throw 2025-10-29
+  pysonos = throw "'pysonos' was removed because Home Assistant now uses 'soco'"; # added 2026-12-24
   pysqlcipher3 = throw "'pysqlcipher3' has been removed as it was abandoned upstream and broken"; # Added 2025-12-30
   PyStemmer = throw "'PyStemmer' has been renamed to/replaced by 'pystemmer'"; # Converted to throw 2025-10-29
   pysuez = throw "'pysuez' has been renamed to/replaced by 'pysuezv2'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d86bad6628cf..7a4ee4f35fd5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16646,8 +16646,6 @@ self: super: with self; {
 
   pysomfymylink = callPackage ../development/python-modules/pysomfymylink { };
 
-  pysonos = callPackage ../development/python-modules/pysonos { };
-
   pysoundfile = self.soundfile; # Alias added 23-06-2019
 
   pyspark = callPackage ../development/python-modules/pyspark { };
