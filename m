From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.python-sane: rename from sane
Date: Sat, 12 Dec 2026 15:20:49 +0000
Message-ID: <601400.patch.9d32eeb39a3e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9d32eeb39a3ef7752de2d9eeb8680fe1bbb0d632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152049.-_XrEKXUhlN4SooQrg3qX6_dklA6XUEwhX1AmEEHYtM@z>

---
 pkgs/by-name/oc/ocrfeeder/package.nix         |  2 +-
 pkgs/by-name/sc/scantpaper/package.nix        |  2 +-
 .../python-modules/python-sane/default.nix    | 27 +++++++++++++++++++
 .../python-modules/sane/default.nix           | 27 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  6 +++--
 6 files changed, 34 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-sane/default.nix
 delete mode 100644 pkgs/development/python-modules/sane/default.nix

diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
index 939cec38d738..335397f76f1f 100644
--- a/pkgs/by-name/oc/ocrfeeder/package.nix
+++ b/pkgs/by-name/oc/ocrfeeder/package.nix
@@ -21,7 +21,7 @@ let
   pythonEnv = python3.withPackages (
     ps: with ps; [
       pyenchant
-      sane
+      python-sane
       pillow
       reportlab
       odfpy
diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index ac26f8a5c81a..6899552d7c6b 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -64,7 +64,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       ocrmypdf
       pycairo
       pygobject3
-      sane
+      python-sane
       tesserocr
       python-iso639
     ])
diff --git a/pkgs/development/python-modules/python-sane/default.nix b/pkgs/development/python-modules/python-sane/default.nix
new file mode 100644
index 000000000000..74d436b5ed55
--- /dev/null
+++ b/pkgs/development/python-modules/python-sane/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  sane-backends,
+}:
+
+buildPythonPackage rec {
+  pname = "python-sane";
+  version = "2.9.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "python-sane";
+    hash = "sha256-JAmOuDxujhsBEm5q16WwR5wHsBPF0iBQm1VYkv5JJd4=";
+  };
+
+  buildInputs = [ sane-backends ];
+
+  meta = {
+    homepage = "https://github.com/python-pillow/Sane";
+    description = "Python interface to the SANE scanner and frame grabber";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/development/python-modules/sane/default.nix b/pkgs/development/python-modules/sane/default.nix
deleted file mode 100644
index cfd987630707..000000000000
--- a/pkgs/development/python-modules/sane/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  sane-backends,
-}:
-
-buildPythonPackage rec {
-  pname = "sane";
-  version = "2.9.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "python-sane";
-    hash = "sha256-JAmOuDxujhsBEm5q16WwR5wHsBPF0iBQm1VYkv5JJd4=";
-  };
-
-  buildInputs = [ sane-backends ];
-
-  meta = {
-    homepage = "https://github.com/python-pillow/Sane";
-    description = "Python interface to the SANE scanner and frame grabber";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4b2cb7408953..53aefe3ff38d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -766,6 +766,7 @@ mapAliases {
   ruamel_yaml = throw "'ruamel_yaml' has been renamed to/replaced by 'ruamel-yaml'"; # Converted to throw 2025-10-29
   ruamel_yaml_clib = throw "'ruamel_yaml_clib' has been renamed to/replaced by 'ruamel-yaml-clib'"; # Converted to throw 2025-10-29
   ruffus = throw "'ruffus' has been removed as it was unmaintained and abandoned upstream"; # Added 2026-03-21
+  sane = python-sane; # added 2026-12-16
   sapi-python-client = throw "'sapi-python-client' has been renamed to/replaced by 'kbcstorage'"; # Converted to throw 2025-10-29
   schemainspect = throw "schemainspect has been removed because it has transitively been marked broken since May 2024, and is unmaintained upstream."; # Added 2025-10-11
   scikitimage = throw "'scikitimage' has been renamed to/replaced by 'scikit-image'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fdeec4ef295..26bf407a4711 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17623,6 +17623,10 @@ self: super: with self; {
 
   python-rtmidi = callPackage ../development/python-modules/python-rtmidi { };
 
+  python-sane = callPackage ../development/python-modules/python-sane {
+    inherit (pkgs) sane-backends;
+  };
+
   python-sat = callPackage ../development/python-modules/python-sat { };
 
   python-sbom = callPackage ../development/python-modules/python-sbom { inherit (pkgs) cmake; };
@@ -19032,8 +19036,6 @@ self: super: with self; {
 
   samsungtvws = callPackage ../development/python-modules/samsungtvws { };
 
-  sane = callPackage ../development/python-modules/sane { inherit (pkgs) sane-backends; };
-
   saneyaml = callPackage ../development/python-modules/saneyaml { };
 
   sanic = callPackage ../development/python-modules/sanic {
