From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.bme280spi: drop
Date: Fri, 25 Dec 2026 01:10:46 +0000
Message-ID: <607097.patch.7e6cecbab0cf@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/7e6cecbab0cf4f86defd77990f3691fb9353014a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bme280spi/default.nix      | 30 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bme280spi/default.nix

diff --git a/pkgs/development/python-modules/bme280spi/default.nix b/pkgs/development/python-modules/bme280spi/default.nix
deleted file mode 100644
index 2bcf8b165477..000000000000
--- a/pkgs/development/python-modules/bme280spi/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  spidev,
-}:
-
-buildPythonPackage rec {
-  pname = "bme280spi";
-  version = "0.2.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-UWgqzv2m8p6q+fN4Fe2/3UjvDp8VCUGezq/ntEDt3G4=";
-  };
-
-  propagatedBuildInputs = [ spidev ];
-
-  # no tests implemented
-  doCheck = false;
-
-  meta = {
-    description = "Library for BME280 sensor through spidev";
-    mainProgram = "bme280spi";
-    homepage = "https://github.com/Kuzj/bme280spi";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 871fcd7dbebd..3057ab8ff7eb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -165,6 +165,7 @@ mapAliases {
   BlinkStick = throw "'BlinkStick' has been renamed to/replaced by 'blinkstick'"; # Converted to throw 2025-10-29
   blockchain = throw "'blockchain' has been removed because its source is unavailable"; # added 2026-07-20
   bloodhound-py = bloodhound; # added 2026-08-04
+  bme280spi = throw "'bme280spi' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
   brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d797a640e2a6..c6526a3ef49d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2609,8 +2609,6 @@ self: super: with self; {
 
   blurhash-python = callPackage ../development/python-modules/blurhash-python { };
 
-  bme280spi = callPackage ../development/python-modules/bme280spi { };
-
   bme680 = callPackage ../development/python-modules/bme680 { };
 
   bnnumerizer = callPackage ../development/python-modules/bnnumerizer { };
