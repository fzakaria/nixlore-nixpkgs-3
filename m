From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python.pkgs.aafigure move to separate expression
Date: Fri, 14 Jul 2017 10:28:10 +0000
Message-ID: <27379.patch.5bb3bb0459ba@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379/commits/5bb3bb0459bacbdc3ea6f02f8491af4d06e4bf9a
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aafigure/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 29 +--------------
 2 files changed, 36 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/aafigure/default.nix

diff --git a/pkgs/development/python-modules/aafigure/default.nix b/pkgs/development/python-modules/aafigure/default.nix
new file mode 100644
index 000000000000..f5bc4eb80b1d
--- /dev/null
+++ b/pkgs/development/python-modules/aafigure/default.nix
@@ -0,0 +1,35 @@
+{
+stdenv, lib, buildPythonPackage, fetchPypi,
+pillow
+}:
+
+buildPythonPackage rec {
+  pname = "aafigure";
+  version = "0.5";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "090c88beb091d28a233f854e239713aa15d8d1906ea16211855345c912e8a091";
+  };
+
+  propagatedBuildInputs = [ pillow ];
+
+  # error: invalid command 'test'
+  doCheck = false;
+
+  # Fix impurity. TODO: Do the font lookup using fontconfig instead of this
+  # manual method. Until that is fixed, we get this whenever we run aafigure:
+  #   WARNING: font not found, using PIL default font
+  patchPhase = ''
+    sed -i "s|/usr/share/fonts|/nonexisting-fonts-path|" aafigure/PILhelper.py
+  '';
+
+  meta = {
+    description = "ASCII art to image converter";
+    homepage = https://launchpad.net/aafigure/;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ bjornfor ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44bd507bca4b..6e0602650b16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -262,34 +262,7 @@ in {
 
   # packages defined here
 
-  aafigure = buildPythonPackage rec {
-    name = "aafigure-0.5";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/a/aafigure/${name}.tar.gz";
-      sha256 = "090c88beb091d28a233f854e239713aa15d8d1906ea16211855345c912e8a091";
-    };
-
-    propagatedBuildInputs = with self; [ pillow ];
-
-    # error: invalid command 'test'
-    doCheck = false;
-
-    # Fix impurity. TODO: Do the font lookup using fontconfig instead of this
-    # manual method. Until that is fixed, we get this whenever we run aafigure:
-    #   WARNING: font not found, using PIL default font
-    patchPhase = ''
-      sed -i "s|/usr/share/fonts|/nonexisting-fonts-path|" aafigure/PILhelper.py
-    '';
-
-    meta = {
-      description = "ASCII art to image converter";
-      homepage = https://launchpad.net/aafigure/;
-      license = licenses.bsd2;
-      platforms = platforms.linux;
-      maintainers = with maintainers; [ bjornfor ];
-    };
-  };
+  aafigure = callPackage ../development/python-modules/aafigure { };
 
   altair = buildPythonPackage rec {
     name = "altair-1.2.0";
