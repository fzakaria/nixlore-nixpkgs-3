From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2026.11.3 -> 2026.12.1
Date: Thu, 17 Dec 2026 22:20:57 +0000
Message-ID: <603971.patch.03bd59f40f51@nixpkgs.nixlore.dev>
In-Reply-To: <603971@nixpkgs.nixlore.dev>
References: <603971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603971/commits/03bd59f40f5129c5ce7262a63f74d05f2905f7a5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/esphome/compare/2026.11.3...2026.12.1

Changelog: https://github.com/esphome/esphome/releases/tag/2026.12.1
---
 pkgs/by-name/es/esphome/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 2728db7a8840..da135b44477c 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -20,14 +20,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.11.3";
+  version = "2026.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-Dpcwsl1jL5xEO6DbEXox2DvwvWSKWv8MCpuc+yajNoc=";
+    hash = "sha256-lCM/ENlw7ti8j0NgpowTOXdKS6liehWdOk6tz24F6UQ=";
   };
 
   patches = [
@@ -195,6 +195,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/unit_tests/test_main.py::test_upload_using_esptool_arduino_toolchain"
     # we are not always on apple silicon
     "tests/unit_tests/test_platformio_pch_script.py::test_pch_script_gcc10_wrapper_on_apple_silicon"
+    # venv cannot be created
+    "tests/script/test_setup.py::test_environment_ready_against_real_interpreter"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # OSError: No username set in the environment
