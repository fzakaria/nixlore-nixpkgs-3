From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-usbtmc: rename from 'usbtmc' to fix build
Date: Sun, 27 Dec 2026 13:26:32 +0000
Message-ID: <608046.patch.c69bc7b0e33c@nixpkgs.nixlore.dev>
In-Reply-To: <608046@nixpkgs.nixlore.dev>
References: <608046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608046/commits/c69bc7b0e33c19c4a880181b6a46c6e37884a8a5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building python3Package.usbtmc fails with

  Executing pythonMetadataCheckPhase
  No package metadata was found for usbtmc

Change the package name from 'usbtmc' to 'python-usbtmc' to match
upstream and fix the build.

Ref. https://github.com/NixOS/nixpkgs/issues/608011
---
 .../python-modules/python-usbtmc/default.nix  | 28 +++++++++++++++++++
 .../python-modules/usbtmc/default.nix         | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +--
 4 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-usbtmc/default.nix
 delete mode 100644 pkgs/development/python-modules/usbtmc/default.nix

diff --git a/pkgs/development/python-modules/python-usbtmc/default.nix b/pkgs/development/python-modules/python-usbtmc/default.nix
new file mode 100644
index 000000000000..5670847404a2
--- /dev/null
+++ b/pkgs/development/python-modules/python-usbtmc/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pyusb,
+}:
+
+buildPythonPackage rec {
+  pname = "python-usbtmc";
+  version = "0.8";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "python-ivi";
+    repo = "python-usbtmc";
+    rev = "v${version}";
+    hash = "sha256-69kqBTqnVqdWC2mqlXylzb9VkdhwTGZI0Ykf6lqbypI=";
+  };
+
+  propagatedBuildInputs = [ pyusb ];
+
+  meta = {
+    description = "Python implementation of the USBTMC instrument control protocol";
+    homepage = "http://alexforencich.com/wiki/en/python-usbtmc/start";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bjornfor ];
+  };
+}
diff --git a/pkgs/development/python-modules/usbtmc/default.nix b/pkgs/development/python-modules/usbtmc/default.nix
deleted file mode 100644
index 7e933a6c98c5..000000000000
--- a/pkgs/development/python-modules/usbtmc/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  pyusb,
-}:
-
-buildPythonPackage rec {
-  pname = "usbtmc";
-  version = "0.8";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "python-ivi";
-    repo = "python-usbtmc";
-    rev = "v${version}";
-    hash = "sha256-69kqBTqnVqdWC2mqlXylzb9VkdhwTGZI0Ykf6lqbypI=";
-  };
-
-  propagatedBuildInputs = [ pyusb ];
-
-  meta = {
-    description = "Python implementation of the USBTMC instrument control protocol";
-    homepage = "http://alexforencich.com/wiki/en/python-usbtmc/start";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 51d689d9609f..10b65fe811ae 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -892,6 +892,7 @@ mapAliases {
   upass = throw "'upass' has been removed, as its upstream repository has been archived"; # Added 2026-11-08
   update_checker = throw "'update_checker' has been renamed to/replaced by 'update-checker'"; # Converted to throw 2025-10-29
   uranium = throw "'uranium' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-05-22
+  usbtmc = throw "'usbtmc' has been renamed to 'python-usbtmc', to match the upstream name"; # Added 2026-12-27
   vcver = throw "vcver has been removed, since it was an unused leaf package"; # added 2025-08-25
   vega_datasets = throw "'vega_datasets' has been renamed to/replaced by 'vega-datasets'"; # Converted to throw 2025-10-29
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0406e4435d56..b6ce15b3aae6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17757,6 +17757,8 @@ self: super: with self; {
 
   python-utils = callPackage ../development/python-modules/python-utils { };
 
+  python-usbtmc = callPackage ../development/python-modules/python-usbtmc { };
+
   python-vagrant = callPackage ../development/python-modules/python-vagrant { };
 
   python-velbus = callPackage ../development/python-modules/python-velbus { };
@@ -22681,8 +22683,6 @@ self: super: with self; {
 
   usbrelay-py = callPackage ../os-specific/linux/usbrelay/python.nix { };
 
-  usbtmc = callPackage ../development/python-modules/usbtmc { };
-
   usearch = callPackage ../development/python-modules/usearch { };
 
   useful-types = callPackage ../development/python-modules/useful-types { };
