From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.vaa: drop
Date: Thu, 05 Nov 2026 21:31:59 +0000
Message-ID: <583792.patch.b2d1907d1eda@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/b2d1907d1eda82b973cc66161fdd132bddb197bc
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no updates for 6 years, doesn't build anymore.
Only consumer (deal) marks it as optional

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/deal/default.nix           |  2 -
 .../python-modules/vaa/default.nix            | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/vaa/default.nix

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index bc660a1567a9..c08090266e7b 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -15,7 +15,6 @@
   sphinx,
   typeguard,
   urllib3,
-  vaa,
 }:
 
 buildPythonPackage rec {
@@ -52,7 +51,6 @@ buildPythonPackage rec {
     pytestCheckHook
     sphinx
     urllib3
-    vaa
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
deleted file mode 100644
index 60c29f4eb3db..000000000000
--- a/pkgs/development/python-modules/vaa/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  flit-core,
-  pytestCheckHook,
-  cerberus,
-  django,
-  djangorestframework,
-  marshmallow,
-  pyschemes,
-  wtforms,
-  email-validator,
-}:
-
-buildPythonPackage rec {
-  pname = "vaa";
-  version = "0.2.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "life4";
-    repo = "vaa";
-    tag = "v.${version}";
-    hash = "sha256-24GTTJSZ55ejyHoWP1/S3DLTKvOolAJr9UhWoOm84CU=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "requires = [\"flit\"]" "requires = [\"flit_core\"]" \
-      --replace "build-backend = \"flit.buildapi\"" "build-backend = \"flit_core.buildapi\""
-  '';
-
-  nativeBuildInputs = [ flit-core ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    cerberus
-    django
-    djangorestframework
-    marshmallow
-    pyschemes
-    wtforms
-    email-validator
-  ];
-
-  pythonImportsCheck = [ "vaa" ];
-
-  meta = {
-    description = "VAlidators Adapter makes validation by any existing validator with the same interface";
-    homepage = "https://github.com/life4/vaa";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gador ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4591f2d7162b..90493fd4af4e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -895,6 +895,7 @@ mapAliases {
   update_checker = throw "'update_checker' has been renamed to/replaced by 'update-checker'"; # Converted to throw 2025-10-29
   uranium = throw "'uranium' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-05-22
   usbtmc = python-usbtmc; # added 2026-12-27
+  vaa = throw "vaa has been removed due to lack of upstream maintenance "; # added 2026-12-29
   vcver = throw "vcver has been removed, since it was an unused leaf package"; # added 2025-08-25
   vega_datasets = throw "'vega_datasets' has been renamed to/replaced by 'vega-datasets'"; # Converted to throw 2025-10-29
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5001b8069b8e..a3ad42f5c121 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22740,8 +22740,6 @@ self: super: with self; {
 
   uxsim = callPackage ../development/python-modules/uxsim { };
 
-  vaa = callPackage ../development/python-modules/vaa { };
-
   vacuum-map-parser-base = callPackage ../development/python-modules/vacuum-map-parser-base { };
 
   vacuum-map-parser-dreame = callPackage ../development/python-modules/vacuum-map-parser-dreame { };
