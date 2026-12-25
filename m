From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.smhi-pkg: drop
Date: Fri, 25 Dec 2026 01:11:57 +0000
Message-ID: <607097.patch.89facd12953f@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/89facd12953f78a4a650123df88a330777292ff9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smhi-pkg/default.nix       | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/smhi-pkg/default.nix

diff --git a/pkgs/development/python-modules/smhi-pkg/default.nix b/pkgs/development/python-modules/smhi-pkg/default.nix
deleted file mode 100644
index a004af063a6e..000000000000
--- a/pkgs/development/python-modules/smhi-pkg/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytest-asyncio,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "smhi-pkg";
-  version = "1.0.19";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "joysoftware";
-    repo = "pypi_smhi";
-    tag = version;
-    hash = "sha256-8jx2lDBXflnt/Ou+7rnetPEnvpsJ72OWenw8lct+u3M=";
-  };
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Disable tests that needs network access
-    "test_smhi_integration_test"
-    "test_smhi_async_integration_test"
-    "test_smhi_async_integration_test_use_session"
-    "test_smhi_async_get_forecast_integration2"
-    "test_async_error_from_api"
-  ];
-
-  pythonImportsCheck = [ "smhi" ];
-
-  meta = {
-    description = "Python library for accessing SMHI open forecast data";
-    homepage = "https://github.com/joysoftware/pypi_smhi";
-    changelog = "https://github.com/joysoftware/pypi_smhi/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 30cf47fedad9..b8dc7f6fd7e5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -878,6 +878,7 @@ mapAliases {
   slugid = throw "'slugid' has been removed as it was deprecated upstream."; # Added 2026-09-04
   smart_open = throw "'smart_open' has been renamed to/replaced by 'smart-open'"; # Converted to throw 2025-10-29
   smarthab = throw "'smarthab' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  smhi-pkg = throw "'smhi-pkg' was removed because Home Assistant now uses 'pysmhi'"; # added 2026-12-24
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
   sorl_thumbnail = throw "'sorl_thumbnail' has been renamed to/replaced by 'sorl-thumbnail'"; # Converted to throw 2025-10-29
   spacy_models = throw "'spacy_models' has been renamed to/replaced by 'spacy-models'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5677f9679bf0..0567ac103405 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19625,8 +19625,6 @@ self: super: with self; {
 
   smg-grpc-servicer = callPackage ../development/python-modules/smg-grpc-servicer { };
 
-  smhi-pkg = callPackage ../development/python-modules/smhi-pkg { };
-
   smllib = callPackage ../development/python-modules/smllib { };
 
   smmap = callPackage ../development/python-modules/smmap { };
