From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.herepy: drop
Date: Fri, 25 Dec 2026 01:11:07 +0000
Message-ID: <607097.patch.eefe31900608@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/eefe3190060856f8689044bac39146bef042dd46
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/herepy/default.nix         | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/herepy/default.nix

diff --git a/pkgs/development/python-modules/herepy/default.nix b/pkgs/development/python-modules/herepy/default.nix
deleted file mode 100644
index 0d5c3812c8f1..000000000000
--- a/pkgs/development/python-modules/herepy/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  requests,
-  pytestCheckHook,
-  responses,
-}:
-
-buildPythonPackage rec {
-  pname = "herepy";
-  version = "3.6.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "abdullahselek";
-    repo = "HerePy";
-    tag = version;
-    hash = "sha256-JJUfQClB4gExxqNfL8u//HCvnO049hm8n3zuRnB0sBE=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [ requests ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-  ];
-
-  pythonImportsCheck = [ "herepy" ];
-
-  meta = {
-    changelog = "https://github.com/abdullahselek/HerePy/releases/tag/${version}";
-    description = "Library that provides a Python interface to the HERE APIs";
-    homepage = "https://github.com/abdullahselek/HerePy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1ecc4e84046e..d6a5521c7c02 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -383,6 +383,7 @@ mapAliases {
   HAP-python = throw "'HAP-python' has been renamed to/replaced by 'hap-python'"; # Converted to throw 2025-10-29
   hcs_utils = throw "'hcs_utils' has been renamed to/replaced by 'hcs-utils'"; # Converted to throw 2025-10-29
   heif-image-plugin = throw "heif-image-plugin has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
+  herepy = throw "'herepy' was removed because Home Assistant now uses 'here-routing' and 'here-transit'"; # added 2026-12-24
   hg-commitsigs = throw "'hg-commitsigs' was removed because it was broken"; # Added 2026-04-25
   hglib = throw "'hglib' has been renamed to/replaced by 'python-hglib'"; # Converted to throw 2025-10-29
   hijri-converter = hijridate; # added 2025-08-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86d1d3ecc22a..479d5fb61e9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7779,8 +7779,6 @@ self: super: with self; {
 
   here-transit = callPackage ../development/python-modules/here-transit { };
 
-  herepy = callPackage ../development/python-modules/herepy { };
-
   heretic-llm = callPackage ../development/python-modules/heretic-llm { };
 
   hetzner = callPackage ../development/python-modules/hetzner { };
