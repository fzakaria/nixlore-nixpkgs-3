From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.sabyenc3: drop
Date: Mon, 21 Dec 2026 19:37:16 +0000
Message-ID: <605668.patch.9f725efffe65@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/9f725efffe65b30c0e4b630595000da53ddae011
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SABnzbd was the last consumer and uses SABCTools for yEnc decoding.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../python-modules/sabyenc3/default.nix       | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sabyenc3/default.nix

diff --git a/pkgs/development/python-modules/sabyenc3/default.nix b/pkgs/development/python-modules/sabyenc3/default.nix
deleted file mode 100644
index d43da3a34288..000000000000
--- a/pkgs/development/python-modules/sabyenc3/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "sabyenc3";
-  version = "5.4.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-89ZfKnC8sT7xvq4P9rs7aa2uGElwNfjNT/5OWvGqL0E=";
-  };
-
-  # Tests are not included in pypi distribution
-  doCheck = false;
-
-  pythonImportsCheck = [ "sabyenc3" ];
-
-  meta = {
-    description = "yEnc Decoding for Python 3";
-    homepage = "https://github.com/sabnzbd/sabyenc/";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cbea43fce52a..cb427f73266d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -759,6 +759,7 @@ mapAliases {
   ruamel_yaml = throw "'ruamel_yaml' has been renamed to/replaced by 'ruamel-yaml'"; # Converted to throw 2025-10-29
   ruamel_yaml_clib = throw "'ruamel_yaml_clib' has been renamed to/replaced by 'ruamel-yaml-clib'"; # Converted to throw 2025-10-29
   ruffus = throw "'ruffus' has been removed as it was unmaintained and abandoned upstream"; # Added 2026-03-21
+  sabyenc3 = throw "'sabyenc3' was removed because its only consumer, SABnzbd, now uses 'sabctools'"; # added 2026-12-21
   sapi-python-client = throw "'sapi-python-client' has been renamed to/replaced by 'kbcstorage'"; # Converted to throw 2025-10-29
   schemainspect = throw "schemainspect has been removed because it has transitively been marked broken since May 2024, and is unmaintained upstream."; # Added 2025-10-11
   scikitimage = throw "'scikitimage' has been renamed to/replaced by 'scikit-image'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cb297ca1033..51708015f2b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19004,8 +19004,6 @@ self: super: with self; {
 
   sabctools = callPackage ../development/python-modules/sabctools { };
 
-  sabyenc3 = callPackage ../development/python-modules/sabyenc3 { };
-
   sacn = callPackage ../development/python-modules/sacn { };
 
   sacrebleu = callPackage ../development/python-modules/sacrebleu { };
