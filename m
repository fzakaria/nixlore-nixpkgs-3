From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Move pew and pipenv out of python-packages.nix, other CR changes
Date: Sun, 15 Oct 2017 16:28:23 +0000
Message-ID: <30442.patch.4192053600d4@nixpkgs.nixlore.dev>
In-Reply-To: <30442@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442/commits/4192053600d4c3830b8208d22d2362734ca1b261
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pew/default.nix    | 32 ++++++++++++++
 pkgs/development/tools/pipenv/default.nix | 24 ++++++++++
 pkgs/top-level/all-packages.nix           |  3 ++
 pkgs/top-level/python-packages.nix        | 53 -----------------------
 4 files changed, 59 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/tools/pew/default.nix
 create mode 100644 pkgs/development/tools/pipenv/default.nix

diff --git a/pkgs/development/tools/pew/default.nix b/pkgs/development/tools/pew/default.nix
new file mode 100644
index 000000000000..16fc48174175
--- /dev/null
+++ b/pkgs/development/tools/pew/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, python3Packages }:
+with python3Packages; buildPythonApplication rec {
+    name = "${pname}-${version}";
+    pname = "pew";
+    version = "1.1.0";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "0b8z1vjsll1kgnh3mmdjps5rr9gayy091rapp2dra71jrwkx3yfh";
+    };
+
+    propagatedBuildInputs = [ virtualenv virtualenv-clone setuptools ];
+
+    postFixup = ''
+      set -euo pipefail
+      PEW_SITE="$out/lib/${python.libPrefix}/site-packages"
+      SETUPTOOLS="${setuptools}/lib/${python.libPrefix}/site-packages"
+      SETUPTOOLS_SITE=$SETUPTOOLS/$(cat $SETUPTOOLS/setuptools.pth)
+      CLONEVENV_SITE="${virtualenv-clone}/lib/${python.libPrefix}/site-packages"
+      SITE_PACKAGES="[\'$PEW_SITE\',\'$SETUPTOOLS_SITE\',\'$CLONEVENV_SITE\']"
+      substituteInPlace $PEW_SITE/pew/pew.py \
+        --replace "from pew.pew" "import sys; sys.path.extend($SITE_PACKAGES); from pew.pew" \
+        --replace 'sys.executable, "-m", "virtualenv"' "'${virtualenv}/bin/virtualenv'"
+    '';
+
+    meta = with stdenv.lib; {
+      description = "Tools to manage multiple virtualenvs written in pure python";
+      license = licenses.mit;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ berdario ];
+    };
+  }
\ No newline at end of file
diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
new file mode 100644
index 000000000000..01433a6ce4d4
--- /dev/null
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, python3Packages, pew }:
+with python3Packages; buildPythonApplication rec {
+    name = "${pname}-${version}";
+    pname = "pipenv";
+    version = "8.2.7";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "08wkxs6qqgzxamym523bjv7zahg8p9v18x0yi9vwclij5k91iyzm";
+    };
+
+    LC_ALL = "en_US.UTF-8";
+
+    propagatedBuildInputs = [ pew pip requests flake8 ];
+
+    doCheck = false;
+
+    meta = with stdenv.lib; {
+      description = "Python Development Workflow for Humans";
+      license = licenses.mit;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ berdario ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7e19ee1b34c..7e2c623e9fa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6660,6 +6660,9 @@ with pkgs;
 
   svg2tikz = python27Packages.svg2tikz;
 
+  pew = callPackage ../development/tools/pew {};
+  pipenv = callPackage ../development/tools/pipenv {};
+
   pyrex = pyrex095;
 
   pyrex095 = callPackage ../development/interpreters/pyrex/0.9.5.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 026861051b73..a34f7d1a1a42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6989,38 +6989,6 @@ in {
     };
   };
 
-  pew = buildPythonPackage rec {
-    name = "pew-1.1.0";
-
-    disabled = pythonOlder "3.4"; # old versions require backported libraries
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pew/${name}.tar.gz";
-      sha256 = "0b8z1vjsll1kgnh3mmdjps5rr9gayy091rapp2dra71jrwkx3yfh";
-    };
-
-    propagatedBuildInputs = with self; [ virtualenv virtualenv-clone setuptools ];
-
-    postFixup = ''
-      set -euo pipefail
-      PEW_SITE="$out/lib/${self.python.libPrefix}/site-packages"
-      SETUPTOOLS="${self.setuptools}/lib/${self.python.libPrefix}/site-packages"
-      SETUPTOOLS_SITE=$SETUPTOOLS/$(cat $SETUPTOOLS/setuptools.pth)
-      CLONEVENV_SITE="${self.virtualenv-clone}/lib/${python.libPrefix}/site-packages"
-      SITE_PACKAGES="[\'$PEW_SITE\',\'$SETUPTOOLS_SITE\',\'$CLONEVENV_SITE\']"
-      substituteInPlace $PEW_SITE/pew/pew.py \
-        --replace "from pew.pew" "import sys; sys.path.extend($SITE_PACKAGES); from pew.pew" \
-        --replace 'sys.executable, "-m", "virtualenv"' "'${self.virtualenv}/bin/virtualenv'"
-    '';
-
-    meta = {
-      description = "Tools to manage multiple virtualenvs written in pure python";
-      license = licenses.mit;
-      platforms = platforms.all;
-      maintainers = with maintainers; [ berdario ];
-    };
-  };
-
   pex = buildPythonPackage rec {
     name = "pex-${version}";
     version = "1.2.7";
@@ -15578,27 +15546,6 @@ in {
     };
   };
 
-  pipenv = buildPythonPackage rec {
-    name = "pipenv-8.2.7";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pipenv/${name}.tar.gz";
-      sha256 = "08wkxs6qqgzxamym523bjv7zahg8p9v18x0yi9vwclij5k91iyzm";
-    };
-
-    LC_ALL = "en_US.UTF-8";
-
-    propagatedBuildInputs = with self; [ pew pip requests flake8 ];
-
-    doCheck = false;
-
-    meta = {
-      description = "Python Development Workflow for Humans";
-      license = licenses.mit;
-      platforms = platforms.all;
-    };
-  };
-
   pip-tools = callPackage ../development/python-modules/pip-tools {
     glibcLocales = pkgs.glibcLocales;
   };
