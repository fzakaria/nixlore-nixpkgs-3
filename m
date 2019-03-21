From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.click: allow for build of both versions 6.7 and 7.0
Date: Thu, 21 Mar 2019 09:14:54 +0000
Message-ID: <58023.patch.23253cc2918b@nixpkgs.nixlore.dev>
In-Reply-To: <58023@nixpkgs.nixlore.dev>
References: <58023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58023/commits/23253cc2918bc46a04dc2639b95dfe55dd3a3cee
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click/default.nix          | 23 +++++++++++--------
 .../python-modules/click/fix-paths67.patch    | 13 +++++++++++
 2 files changed, 27 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/click/fix-paths67.patch

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index 561c47069cb8..d37833a0a22f 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -1,19 +1,24 @@
-{ stdenv, buildPythonPackage, fetchPypi, substituteAll, locale, pytest }:
+{ stdenv, buildPythonPackage, fetchFromGitHub, substituteAll, locale, pytest, version ? "7.0" }:
 
 buildPythonPackage rec {
   pname = "click";
-  version = "7.0";
+  inherit version;
 
-  src = fetchPypi {
-    pname = "Click";
-    inherit version;
-    sha256 = "5b94b49521f6456670fdb30cd82a4eca9412788a93fa6dd6df72c94d5a8ff2d7";
+  src = fetchFromGitHub {
+    owner = "pallets";
+    repo = "click";
+    rev = version;
+    sha256 = if version == "7.0"
+      then "13mpfazsbiwwwma19z473sc92mwrla8rcnhvnb9vsgiyd2pz33g0"  # 7.0
+      else "1mhns6c00gnfjzqka995aah0445jzh56mipmypj3xpmrxl3acpq2"; # 6.7
   };
 
-  patches = stdenv.lib.optional (stdenv.lib.versionAtLeast version "6.7") (substituteAll {
-    src = ./fix-paths.patch;
+  patches = [(substituteAll {
+    src = if stdenv.lib.versionAtLeast version "7.0"
+      then ./fix-paths.patch
+      else ./fix-paths67.patch;
     locale = "${locale}/bin/locale";
-  });
+  })];
 
   buildInputs = [ pytest ];
 
diff --git a/pkgs/development/python-modules/click/fix-paths67.patch b/pkgs/development/python-modules/click/fix-paths67.patch
new file mode 100644
index 000000000000..20bcdefed518
--- /dev/null
+++ b/pkgs/development/python-modules/click/fix-paths67.patch
@@ -0,0 +1,13 @@
+diff --git a/click/_unicodefun.py b/click/_unicodefun.py
+index 9e17a38..8595ca3 100644
+--- a/click/_unicodefun.py
++++ b/click/_unicodefun.py
+@@ -60,7 +60,7 @@ def _verify_python3_env():
+     extra = ''
+     if os.name == 'posix':
+         import subprocess
+-        rv = subprocess.Popen(['locale', '-a'], stdout=subprocess.PIPE,
++        rv = subprocess.Popen(['@locale@', '-a'], stdout=subprocess.PIPE,
+                               stderr=subprocess.PIPE).communicate()[0]
+         good_locales = set()
+         has_c_utf8 = False
