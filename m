From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.bme680: drop
Date: Fri, 25 Dec 2026 01:10:47 +0000
Message-ID: <607097.patch.146dba309b09@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/146dba309b09a0a24e5d487ed9b30a079958ac11
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bme680/default.nix         | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bme680/default.nix

diff --git a/pkgs/development/python-modules/bme680/default.nix b/pkgs/development/python-modules/bme680/default.nix
deleted file mode 100644
index 6c01bacba19b..000000000000
--- a/pkgs/development/python-modules/bme680/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-  hatch-fancy-pypi-readme,
-
-  # dependencies
-  smbus2,
-
-  # checks
-  mock,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "bme680";
-  version = "2.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pimoroni";
-    repo = "bme680-python";
-    tag = "v${version}";
-    hash = "sha256-ep0dnok/ycEoUAnOK4QmdqdO0r4ttzSoqHDl7aPengE=";
-  };
-
-  build-system = [
-    hatchling
-    hatch-fancy-pypi-readme
-  ];
-
-  dependencies = [ smbus2 ];
-
-  nativeCheckInputs = [
-    mock
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "bme680" ];
-
-  meta = {
-    description = "Python library for driving the Pimoroni BME680 Breakout";
-    homepage = "https://github.com/pimoroni/bme680-python";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ mic92 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3057ab8ff7eb..e0d4fd3d5667 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -166,6 +166,7 @@ mapAliases {
   blockchain = throw "'blockchain' has been removed because its source is unavailable"; # added 2026-07-20
   bloodhound-py = bloodhound; # added 2026-08-04
   bme280spi = throw "'bme280spi' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  bme680 = throw "'bme680' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
   brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6526a3ef49d..913ecaea0b7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2609,8 +2609,6 @@ self: super: with self; {
 
   blurhash-python = callPackage ../development/python-modules/blurhash-python { };
 
-  bme680 = callPackage ../development/python-modules/bme680 { };
-
   bnnumerizer = callPackage ../development/python-modules/bnnumerizer { };
 
   bnunicodenormalizer = callPackage ../development/python-modules/bnunicodenormalizer { };
