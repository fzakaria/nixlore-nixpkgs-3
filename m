From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esphome: 2026.12.1 -> 2026.12.3
Date: Thu, 24 Dec 2026 00:13:23 +0000
Message-ID: <606713.patch.e34e565ddfa5@nixpkgs.nixlore.dev>
In-Reply-To: <606713@nixpkgs.nixlore.dev>
References: <606713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606713/commits/e34e565ddfa547a04f1dd557ba05933018ee17d1
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Skip a test on Darwin that fails in the build sandbox.

Diff: https://github.com/esphome/esphome/compare/2026.12.1...2026.12.3
Changelog: https://github.com/esphome/esphome/releases/tag/2026.12.3
Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/es/esphome/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index c3d41c2fccd8..7e69c4fe3447 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -21,14 +21,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.12.1";
+  version = "2026.12.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-lCM/ENlw7ti8j0NgpowTOXdKS6liehWdOk6tz24F6UQ=";
+    hash = "sha256-Ek8AM5n6SV/ZkXChkf2jGczOFxulA4hKs9/W5dPnXoA=";
   };
 
   patches = [
@@ -195,6 +195,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # OSError: No username set in the environment
     "tests/unit_tests/test_main.py::test_check_permissions_unreadable_port"
+    # runs dirname without PATH, and the sandbox hides /usr/bin
+    "tests/unit_tests/test_platformio_pch_script.py::test_pch_script_gcc10_wrapper_starts_the_real_cc1plus"
   ];
 
   passthru = {
