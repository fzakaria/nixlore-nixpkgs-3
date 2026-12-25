From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.smarthab: drop
Date: Fri, 25 Dec 2026 01:11:56 +0000
Message-ID: <607097.patch.7a803b712845@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/7a803b71284592651278f8b77c4daffb3eb20508
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smarthab/default.nix       | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/smarthab/default.nix

diff --git a/pkgs/development/python-modules/smarthab/default.nix b/pkgs/development/python-modules/smarthab/default.nix
deleted file mode 100644
index 27338295d123..000000000000
--- a/pkgs/development/python-modules/smarthab/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  aiohttp,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "smarthab";
-  version = "0.21";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "SmartHab";
-    inherit version;
-    hash = "sha256-v5KUVaL3zB4nWzMd5z2YNYcTio2ReVdJiLoF+hUtPM8=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  # no tests on PyPI, no tags on GitLab
-  doCheck = false;
-
-  pythonImportsCheck = [ "pysmarthab" ];
-
-  meta = {
-    description = "Control devices in a SmartHab-powered home";
-    homepage = "https://gitlab.com/outadoc/python-smarthab";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e576ed04f1f4..30cf47fedad9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -877,6 +877,7 @@ mapAliases {
   slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
   slugid = throw "'slugid' has been removed as it was deprecated upstream."; # Added 2026-09-04
   smart_open = throw "'smart_open' has been renamed to/replaced by 'smart-open'"; # Converted to throw 2025-10-29
+  smarthab = throw "'smarthab' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
   sorl_thumbnail = throw "'sorl_thumbnail' has been renamed to/replaced by 'sorl-thumbnail'"; # Converted to throw 2025-10-29
   spacy_models = throw "'spacy_models' has been renamed to/replaced by 'spacy-models'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a42f410c7c6c..5677f9679bf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19609,8 +19609,6 @@ self: super: with self; {
 
   smart-open = callPackage ../development/python-modules/smart-open { };
 
-  smarthab = callPackage ../development/python-modules/smarthab { };
-
   smartthings-local = callPackage ../development/python-modules/smartthings-local { };
 
   smartypants = callPackage ../development/python-modules/smartypants { };
