From: "Gil Rodrigues" <g@gildrb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] potracer: init at 0.0.4; supernotelib: init at 0.7.3
Date: Mon, 28 Dec 2026 10:22:44 +0000
Message-ID: <608409.patch.b6e962cf33a8@nixpkgs.nixlore.dev>
In-Reply-To: <608409@nixpkgs.nixlore.dev>
References: <608409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608409/commits/b6e962cf33a81d7d36eefdb6fef9c721afd39210
X-GitHub-Login: gildrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Eukhe (Qwen4-35B-A3B)
---
 maintainers/maintainer-list.nix               |  5 ++
 .../python-modules/potracer/default.nix       | 31 ++++++++++++
 .../python-modules/supernotelib/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/potracer/default.nix
 create mode 100644 pkgs/development/python-modules/supernotelib/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9245ff4ed7f1..7cf08f6fda04 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10848,6 +10848,11 @@
       }
     ];
   };
+  gildrb = {
+    name = "Gil Rodrigues";
+    github = "gildrb";
+    githubId = 173549478;
+  };
   gilice = {
     email = "gilice@proton.me";
     github = "algorithmiker";
diff --git a/pkgs/development/python-modules/potracer/default.nix b/pkgs/development/python-modules/potracer/default.nix
new file mode 100644
index 000000000000..b523834201af
--- /dev/null
+++ b/pkgs/development/python-modules/potracer/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  numpy,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "potracer";
+  version = "0.0.4";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-MsvbmERGBmvPvotgAUKlS5D6baJ0tpIZRzIF1uTAlxM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "potrace" ];
+
+  meta = {
+    description = "Pure Python port of Potrace";
+    homepage = "https://github.com/tatarize/potrace";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.gildrb ];
+  };
+})
diff --git a/pkgs/development/python-modules/supernotelib/default.nix b/pkgs/development/python-modules/supernotelib/default.nix
new file mode 100644
index 000000000000..dd617ef93e41
--- /dev/null
+++ b/pkgs/development/python-modules/supernotelib/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  colour,
+  fusepy,
+  numpy,
+  pillow,
+  potracer,
+  pypng,
+  reportlab,
+  svglib,
+  svgwrite,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "supernotelib";
+  version = "0.7.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-gNBnevsWdKKpY8acZWtsGQ7CkHFhpkRX+3YScfswSXs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    colour
+    fusepy
+    numpy
+    pillow
+    potracer
+    pypng
+    reportlab
+    svglib
+    svgwrite
+  ];
+
+  pythonImportsCheck = [ "supernotelib.converter" ];
+
+  meta = {
+    description = "Converter for Ratta Supernote .note files";
+    homepage = "https://github.com/jya-dev/supernote-tool";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.gildrb ];
+    mainProgram = "supernote-tool";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94965bde6c69..e55178f4d7de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14300,6 +14300,8 @@ self: super: with self; {
 
   potr = callPackage ../development/python-modules/potr { };
 
+  potracer = callPackage ../development/python-modules/potracer { };
+
   power = callPackage ../development/python-modules/power { };
 
   powerapi = callPackage ../development/python-modules/powerapi { };
@@ -20776,6 +20778,8 @@ self: super: with self; {
 
   super-collections = callPackage ../development/python-modules/super-collections { };
 
+  supernotelib = callPackage ../development/python-modules/supernotelib { };
+
   superqt = callPackage ../development/python-modules/superqt { };
 
   supervise-api = callPackage ../development/python-modules/supervise-api { };
