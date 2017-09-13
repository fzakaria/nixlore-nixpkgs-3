From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Kivy: cleanup
Date: Wed, 13 Sep 2017 09:12:46 +0000
Message-ID: <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
In-Reply-To: <29305@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305/commits/fa37afb6e908c5d3a9f6a2b31637632718b5074e
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the comments by @FRidh
(once no more questions/remarks remain, I'll squash the commits into a single one)
---
 .../python-modules/kivy/default.nix           | 12 +++++----
 .../python-modules/kivy/kivy-garden.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 23 ++---------------
 3 files changed, 34 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/kivy/kivy-garden.nix

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index b42da9737596..d2dcf8f1122c 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, maintainers, platforms, licenses, pkgs, self }:
+{ stdenv, buildPythonPackage, fetchPypi, maintainers, platforms, licenses, pkgs, self }:
 
 # From the 1.10.0 documentation:
 # "This version of Kivy requires at least Cython version 0.23, and has been
@@ -12,10 +12,12 @@ assert stdenv.lib.versionAtLeast self.cython.version "0.23";
 # assert stdenv.lib.versionOlder self.cython.version "0.25.3";
 
 buildPythonPackage rec {
-  name = "Kivy-1.10.0";
+  pname = "Kivy";
+  version = "1.10.0";
+  name = "${pname}-${version}";
 
-  src = pkgs.fetchurl {
-    url = "mirror://pypi/k/kivy/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "1394zh6kvf7k5d8vlzxcsfcailr3q59xwg9b1n7qaf25bvyq1h98";
   };
 
@@ -48,6 +50,7 @@ buildPythonPackage rec {
     # https://kivy.org/docs/installation/installation-linux.html
 
     pkgs.mesa
+    pkgs.mtdev
 
     pkgs.SDL2
     pkgs.SDL2_image
@@ -69,7 +72,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = with self; [
     pillow
-    pkgs.mtdev
     ] ;
 
   # We're not currently running tests, because there are 38 errors and 1 failure
diff --git a/pkgs/development/python-modules/kivy/kivy-garden.nix b/pkgs/development/python-modules/kivy/kivy-garden.nix
new file mode 100644
index 000000000000..3d038d21aa3f
--- /dev/null
+++ b/pkgs/development/python-modules/kivy/kivy-garden.nix
@@ -0,0 +1,25 @@
+# The sole reason for this package is that it is a (questionable) dependency of Kivy
+{ buildPythonPackage, fetchPypi, maintainers, platforms, licenses, pkgs, self }:
+
+buildPythonPackage rec {
+  pname = "kivy-garden";
+  version = "0.1.4";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0wkcpr2zc1q5jb0bi7v2dgc0vs5h1y7j42mviyh764j2i0kz8mn2";
+  };
+
+  buildInputs = with self; [ ];
+  propagatedBuildInputs = with self; [ requests ];
+
+  meta = {
+    description = "The kivy garden installation script, split into its own package for convenient use in buildozer.";
+
+    homepage    = "https://pypi.python.org/pypi/kivy-garden";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ vanschelven ];
+    platforms   = platforms.unix;  # Can only test linux; in principle other platforms are supported
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59b1be67bccd..9ffe731bb231 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11176,28 +11176,9 @@ in {
 
   keyring = callPackage ../development/python-modules/keyring { };
 
-  kivy = callPackage ../development/python-modules/kivy { inherit stdenv buildPythonPackage maintainers platforms licenses pkgs self ; };
+  kivy = callPackage ../development/python-modules/kivy { inherit stdenv buildPythonPackage fetchPypi maintainers platforms licenses pkgs self ; };
 
-  kivygarden = buildPythonPackage rec {
-    # The sole reason for this package is that it is a (questionable) dependency of Kivy
-    name = "kivy-garden-0.1.4";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/k/kivy-garden/${name}.tar.gz";
-      sha256 = "0wkcpr2zc1q5jb0bi7v2dgc0vs5h1y7j42mviyh764j2i0kz8mn2";
-    };
-
-    buildInputs = with self; [ requests ];
-
-    meta = {
-      description = "The kivy garden installation script, split into its own package for convenient use in buildozer.";
-
-      homepage    = "https://pypi.python.org/pypi/kivy-garden";
-      license     = licenses.mit;
-      maintainers = with maintainers; [ vanschelven ];
-      platforms   = platforms.unix;  # Can only test linux; in principle other platforms are supported
-    };
-  };
+  kivygarden = callPackage ../development/python-modules/kivy/kivy-garden.nix { inherit buildPythonPackage fetchPypi maintainers platforms licenses pkgs self ; };
 
   klaus = buildPythonPackage rec {
     version = "0.9.1";
