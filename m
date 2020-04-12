From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] Prepare support for python wrappings
Date: Sun, 12 Apr 2020 20:51:18 +0000
Message-ID: <85103.patch.aea2b5a2a612@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/aea2b5a2a61247b80f0e3acbd5ef8fb47e87c946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix                | 72 +++++++++++++++----
 .../python-modules/Babel/default.nix          |  7 +-
 .../python-modules/alabaster/default.nix      |  7 +-
 .../python-modules/certifi/default.nix        |  6 ++
 .../python-modules/chardet/default.nix        |  7 +-
 .../python-modules/cycler/default.nix         |  6 ++
 .../python-modules/dateutil/default.nix       |  7 +-
 .../python-modules/dbus/default.nix           |  6 ++
 .../python-modules/docutils/default.nix       |  5 ++
 .../python-modules/html5lib/default.nix       |  6 ++
 .../python-modules/idna/default.nix           |  8 ++-
 .../python-modules/imagesize/default.nix      |  6 ++
 .../python-modules/jinja2/default.nix         |  6 ++
 .../python-modules/kiwisolver/default.nix     |  6 ++
 .../python-modules/matplotlib/default.nix     | 10 ++-
 .../python-modules/mock/default.nix           |  5 ++
 .../python-modules/numpy/default.nix          |  3 +
 .../python-modules/pyparsing/default.nix      |  7 +-
 pkgs/development/python-modules/pyqt/5.x.nix  |  6 ++
 .../python-modules/pytz/default.nix           |  5 ++
 .../python-modules/requests/default.nix       |  7 +-
 .../python-modules/setuptools/default.nix     |  5 ++
 .../python-modules/simplejson/default.nix     |  6 ++
 .../python-modules/six/default.nix            |  6 ++
 .../snowballstemmer/default.nix               |  8 ++-
 .../python-modules/sphinx/default.nix         |  5 ++
 .../python-modules/tkinter/default.nix        |  5 ++
 .../python-modules/tornado/default.nix        |  5 ++
 .../python-modules/urllib3/default.nix        |  7 +-
 .../python-modules/whoosh/default.nix         |  7 +-
 pkgs/top-level/all-packages.nix               | 28 +++++++-
 31 files changed, 250 insertions(+), 30 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 8dffd4eadf6d..e0cca9a630bf 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -26,6 +26,11 @@ let
       # python / other languages wrappings
       GI_TYPELIB_PATH = "linkPkg";
     },
+    /*** Another example value ***
+    linkByEnv ? {
+      QT_PLUGIN_PATH = "link";
+      QML2_IMPORT_PATH = "link";
+    },
     */
     # TODO: Decide what to do when `linkPkg` is used here and the file
     # nix-support/propagated-build-inputs has different values per package
@@ -54,12 +59,26 @@ let
         GI_TYPELIB_PATH = "$out/lib/girepository-1.0";
         QT_PLUGIN_PATH = "$out/${pkgs.qt5.qtbase.qtPluginPrefix}";
         QML2_IMPORT_PATH = "$out/${pkgs.qt5.qtbase.qtQmlPrefix}";
+        # Not using a strict version here as it may confuse someone digging
+        # into the results of this wrapper
+        PYTHONPATH = "$out/python-sitePackages";
       };
       # If you want an environment variable to have a single value and that's it,
       # put it here:
       singleValue = [
         "GDK_PIXBUF_MODULE_FILE"
       ];
+      # To prevent a stack overflow when inspecting a derivation's inputs
+      # recursively, we use this list to tell the function that dives into the
+      # dependency graph, what packages should be skipped instantly.
+      skipDivingInto = with pkgs; [
+        gnu-efi iptables kexectools libapparmor libcap libidn2 libmicrohttpd
+        libnetfilter_conntrack libnftnl libseccomp pciutils systemd acl autogen
+        gnutls guile libevent p11-kit unbound xorg.libXext freetype xorg.libICE
+        libpng_apng kmod libgcrypt curl libkrb5 libssh2 nghttp2 libtool nettle
+        glib libselinux utillinux xorg.libX11 xorg.libxcb xorg.libXdmcp libxslt cracklib
+        linux-pam xorg.libXau libxml2 sqlite readline bison zlib libffi
+      ];
     };
     # recursive function that goes deep through the dependency graph of a given
     # list of packages and creates a list of all buildInputs they all depend
@@ -70,24 +89,48 @@ let
       pkgsFound:
       map (
         pkg:
-        if (builtins.typeOf pkg) == "set" then
-          if builtins.hasAttr "buildInputs" pkg || builtins.hasAttr "propagatedBuildInputs" pkg then
-            # builtins.trace "pkg is of type ${builtins.typeOf pkg} and it's ${builtins.toJSON pkg}, with inputs: ${builtins.toJSON (pkg.buildInputs ++ pkg.propagatedBuildInputs)}" (getAllInputs (pkg.buildInputs ++ pkg.propagatedBuildInputs) (pkgsFound ++ [ pkg ]))
-            (getAllInputs (pkg.buildInputs ++ pkg.propagatedBuildInputs) (pkgsFound ++ [ pkg ]))
-          else
-            pkgsFound ++ [ pkg ]
+        if builtins.isAttrs pkg then
+          let
+            inEncyclopedia = lib.lists.any (
+              knownPkg:
+              # From some reason, pkg == knownPkg doesn't work :/ don't know
+              # why... Never the less this should be good enough
+              pkg.name == knownPkg.name
+            ) encyclopedia.skipDivingInto;
+            inEncyclopedia_ = builtins.trace "${pkg.name} in Encyclopedia: ${builtins.toJSON inEncyclopedia}" inEncyclopedia;
+            diveCheck = (
+              if inEncyclopedia then
+                false
+              else
+                (pkg.buildInputs != [] || pkg.propagatedBuildInputs != [])
+            );
+          in
+            if diveCheck then
+              let
+                # deeperPkgs = builtins.trace "inspecting ${pkg.name}" pkg.buildInputs ++ pkg.propagatedBuildInputs;
+                deeperPkgs = pkg.buildInputs ++ pkg.propagatedBuildInputs;
+                currentPkgs = pkgsFound ++ pkgs;
+              in
+                (getAllInputs deeperPkgs currentPkgs)
+            else
+              pkgsFound ++ [ pkg ]
         else
-          # builtins.trace "pkg is not a set but a ${builtins.typeOf pkg} at ${builtins.toJSON pkg}, current pkgsFound is ${builtins.toJSON pkgsFound}" pkgsFound
-          pkgsFound
-      ) pkgs;
+          []
+      ) pkgs
+    ;
     allPkgs = (lib.lists.flatten pkgList) ++ extraPkgsByOverride ++ extraPkgs;
+    allPkgs_ = builtins.trace "allPkgs is: ${builtins.toJSON allPkgs}" allPkgs;
     allInputs = lib.lists.unique (lib.lists.flatten (getAllInputs allPkgs []));
-    # allInputs_ = builtins.trace "allInputs is: ${builtins.toJSON allInputs}" allInputs;
+    allInputs_ = builtins.trace "allInputs is: ${builtins.toJSON allInputs}" allInputs;
     # filter out of all the inputs the packages with the propagateEnv attribute
     envPkgs = builtins.filter (
       pkg:
-      (builtins.hasAttr "propagateEnv" pkg)
+      if builtins.isAttrs pkg then
+        (builtins.hasAttr "propagateEnv" pkg)
+      else
+        false
     ) allInputs;
+    envPkgs_ = builtins.trace "envPkgs is: ${builtins.toJSON envPkgs}" envPkgs;
     # Given a package, it's outputs and an envStr such as found in the values
     # of passthru's `propagateEnv`, it replaces all occurences of %<outname>%
     # from envStr according to the pkg.outputs
@@ -144,7 +187,8 @@ let
                 {
                   linkType = "pkg";
                   linkTo = "$out";
-                  linkFrom = pkg;
+                  # Should this be `pkg.dev` or simply `pkg` ?
+                  linkFrom = pkg.out;
                 }
             else
               abort "neowrap.nix: I was requested to symlink paths of propagated environment for env var `${name}` but I don't know where to put these files as they are not in my encyclopedia"
@@ -220,9 +264,9 @@ let
 
     buildInputs = [ makeWrapper lndir ];
     postBuild = ''
-      ${builtins.concatStringsSep "\n" linkCmds_}
+      ${builtins.concatStringsSep "\n" linkCmds}
       for i in $out/bin/*; do
-        wrapProgram "$i" ${builtins.concatStringsSep " " makeWrapperArgs_}
+        wrapProgram "$i" ${builtins.concatStringsSep " " makeWrapperArgs}
       done
     '';
   };
diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
index 1074d2eef48c..9d91662d17ad 100644
--- a/pkgs/development/python-modules/Babel/default.nix
+++ b/pkgs/development/python-modules/Babel/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi, fetchpatch, pytz, pytest, freezegun, glibcLocales }:
+{ stdenv, python, lib, buildPythonPackage, fetchPypi, fetchpatch, pytz, pytest, freezegun, glibcLocales }:
 
 buildPythonPackage rec {
   pname = "Babel";
@@ -29,6 +29,11 @@ buildPythonPackage rec {
       sha256 = "09yny8614knr8ngrrddmqzkxk70am135rccv2ncc6dji4xbqbfln";
     })
   ];
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   propagatedBuildInputs = [ pytz ];
 
diff --git a/pkgs/development/python-modules/alabaster/default.nix b/pkgs/development/python-modules/alabaster/default.nix
index d54741b63ea2..aba74687248d 100644
--- a/pkgs/development/python-modules/alabaster/default.nix
+++ b/pkgs/development/python-modules/alabaster/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ stdenv, buildPythonPackage, fetchPypi, python
 , pygments }:
 
 buildPythonPackage rec {
@@ -14,6 +14,11 @@ buildPythonPackage rec {
 
   # No tests included
   doCheck = false;
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/bitprophet/alabaster";
diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index 35df76e68cdb..7a151b98a733 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchPypi
 , buildPythonPackage
+, python
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,11 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "25b64c7da4cd7479594d035c08c2d809eb4aab3a26e5a990ea98cc450c320f1f";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = {
     homepage = "http://certifi.io/";
diff --git a/pkgs/development/python-modules/chardet/default.nix b/pkgs/development/python-modules/chardet/default.nix
index 1a8b1f36e998..0f1655c72a9f 100644
--- a/pkgs/development/python-modules/chardet/default.nix
+++ b/pkgs/development/python-modules/chardet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, fetchpatch
+{ stdenv, buildPythonPackage, fetchPypi, fetchpatch, python
 , pytest, pytestrunner, hypothesis }:
 
 buildPythonPackage rec {
@@ -9,6 +9,11 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "1bpalpia6r5x1kknbk11p1fzph56fmmnp405ds8icksd3knr5aw4";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   patches = [
     # Add pytest 4 support. See: https://github.com/chardet/chardet/pull/174
diff --git a/pkgs/development/python-modules/cycler/default.nix b/pkgs/development/python-modules/cycler/default.nix
index 643a57e259ff..6952a98e2012 100644
--- a/pkgs/development/python-modules/cycler/default.nix
+++ b/pkgs/development/python-modules/cycler/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage rec {
   # https://github.com/matplotlib/cycler/issues/31
   doCheck = false;
 
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
   meta = {
     description = "Composable style cycles";
     homepage = "https://github.com/matplotlib/cycler";
diff --git a/pkgs/development/python-modules/dateutil/default.nix b/pkgs/development/python-modules/dateutil/default.nix
index 88024265d948..89e77d1f435b 100644
--- a/pkgs/development/python-modules/dateutil/default.nix
+++ b/pkgs/development/python-modules/dateutil/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, six, setuptools_scm, pytest }:
+{ stdenv, buildPythonPackage, fetchPypi, six, setuptools_scm, pytest, python }:
 buildPythonPackage rec {
   pname = "python-dateutil";
   version = "2.8.1";
@@ -17,6 +17,11 @@ buildPythonPackage rec {
 
   # Requires fixing
   doCheck = false;
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with stdenv.lib; {
     description = "Powerful extensions to the standard datetime module";
diff --git a/pkgs/development/python-modules/dbus/default.nix b/pkgs/development/python-modules/dbus/default.nix
index 855ee930b772..a20933aaebdd 100644
--- a/pkgs/development/python-modules/dbus/default.nix
+++ b/pkgs/development/python-modules/dbus/default.nix
@@ -19,6 +19,12 @@ buildPythonPackage rec {
 
   disabled = isPyPy;
 
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ dbus dbus-glib ]
     # My guess why it's sometimes trying to -lncurses.
diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index 8c1fb3720ca1..2d66650e6781 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
   checkPhase = lib.optionalString (isPy3k && stdenv.isDarwin) ''LANG="en_US.UTF-8" LC_ALL="en_US.UTF-8" '' + ''
     ${python.interpreter} test/alltests.py
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   # Create symlinks lacking a ".py" suffix, many programs depend on these names
   postFixup = ''
diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
index 81042ac34098..b9e76977564a 100644
--- a/pkgs/development/python-modules/html5lib/default.nix
+++ b/pkgs/development/python-modules/html5lib/default.nix
@@ -7,6 +7,7 @@
 , mock
 , six
 , webencodings
+, python
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,11 @@ buildPythonPackage rec {
     rm html5lib/tests/test_stream.py
     py.test
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = {
     homepage = "https://github.com/html5lib/html5lib-python";
diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index 5e5d623ff10e..cdbac84c8e15 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, python
 }:
 
 buildPythonPackage rec {
@@ -11,10 +12,15 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "c357b3f628cf53ae2c4c05627ecc484553142ca23264e593d327bcde5e9c3407";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = {
     homepage = "https://github.com/kjd/idna/";
     description = "Internationalized Domain Names in Applications (IDNA)";
     license = lib.licenses.bsd3;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/imagesize/default.nix b/pkgs/development/python-modules/imagesize/default.nix
index aa7f1ea47249..83f1ff8a0751 100644
--- a/pkgs/development/python-modules/imagesize/default.nix
+++ b/pkgs/development/python-modules/imagesize/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, python
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,11 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "f3832918bc3c66617f92e35f5d70729187676313caa60c187eb0f28b8fe5e3b5";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with stdenv.lib; {
     description = "Getting image size from png/jpeg/jpeg2000/gif file";
diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
index 87c44d11a8c8..c0b517732266 100644
--- a/pkgs/development/python-modules/jinja2/default.nix
+++ b/pkgs/development/python-modules/jinja2/default.nix
@@ -3,6 +3,7 @@
 , isPy3k
 , fetchPypi
 , pytest
+, python
 , markupsafe }:
 
 buildPythonPackage rec {
@@ -24,6 +25,11 @@ buildPythonPackage rec {
   checkPhase = ''
     pytest -v tests
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with stdenv.lib; {
     homepage = "http://jinja.pocoo.org/";
diff --git a/pkgs/development/python-modules/kiwisolver/default.nix b/pkgs/development/python-modules/kiwisolver/default.nix
index c54cad1987aa..0acea1206eaf 100644
--- a/pkgs/development/python-modules/kiwisolver/default.nix
+++ b/pkgs/development/python-modules/kiwisolver/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , stdenv
 , libcxx
+, python
 }:
 
 buildPythonPackage rec {
@@ -18,6 +19,11 @@ buildPythonPackage rec {
   
   # Does not include tests
   doCheck = false;
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = {
     description = "A fast implementation of the Cassowary constraint solver";
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 658388eabae4..9afeacd98c60 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -34,9 +34,7 @@ buildPythonPackage rec {
 
   XDG_RUNTIME_DIR = "/tmp";
 
-  nativeBuildInputs = [ pkgconfig ];
-
-  buildInputs = [ python which sphinx stdenv ]
+  nativeBuildInputs = [ pkgconfig python which sphinx stdenv ]
     ++ stdenv.lib.optional enableGhostscript ghostscript
     ++ stdenv.lib.optional stdenv.isDarwin [ Cocoa ];
 
@@ -48,6 +46,12 @@ buildPythonPackage rec {
     ++ stdenv.lib.optionals enableTk [ tcl tk tkinter libX11 ]
     ++ stdenv.lib.optionals enableQt [ pyqt5 ];
 
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
   patches =
     [ ./basedirlist.patch ];
 
diff --git a/pkgs/development/python-modules/mock/default.nix b/pkgs/development/python-modules/mock/default.nix
index de1ff58243e6..2387c4395fb9 100644
--- a/pkgs/development/python-modules/mock/default.nix
+++ b/pkgs/development/python-modules/mock/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
   checkPhase = ''
     ${python.interpreter} -m unittest discover
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with lib; {
     description = "Mock objects for Python";
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index a863ef60d4aa..bb53408e868d 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -70,6 +70,9 @@ in buildPythonPackage rec {
   passthru = {
     blas = blas;
     inherit blasImplementation cfg;
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
   };
 
   # Disable test
diff --git a/pkgs/development/python-modules/pyparsing/default.nix b/pkgs/development/python-modules/pyparsing/default.nix
index 4acc4fa804b3..1974676003a0 100644
--- a/pkgs/development/python-modules/pyparsing/default.nix
+++ b/pkgs/development/python-modules/pyparsing/default.nix
@@ -1,7 +1,7 @@
 { buildPythonPackage
 , fetchFromGitHub
 , lib
-
+, python
 # pythonPackages
 , coverage
 }:
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     coverage run --branch simple_unit_tests.py
     coverage run --branch unitTests.py
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with lib; {
     homepage = "https://github.com/pyparsing/pyparsing";
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 52b27638ac72..513d41ba2633 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -135,6 +135,12 @@ in buildPythonPackage rec {
     ${python.interpreter} -c "${imports}"
   '';
 
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
   doCheck = true;
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/python-modules/pytz/default.nix b/pkgs/development/python-modules/pytz/default.nix
index e7ce3b62b5b8..357b77e26c2e 100644
--- a/pkgs/development/python-modules/pytz/default.nix
+++ b/pkgs/development/python-modules/pytz/default.nix
@@ -12,6 +12,11 @@ buildPythonPackage rec {
   checkPhase = ''
     ${python.interpreter} -m unittest discover -s pytz/tests
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with lib; {
     description = "World timezone definitions, modern and historical";
diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 3d216e4bc44f..c47080462000 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchPypi, buildPythonPackage
+{ stdenv, fetchPypi, buildPythonPackage, python
 , urllib3, idna, chardet, certifi
 , pytest }:
 
@@ -10,6 +10,11 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "11e007a8a2aa0323f5a921e9e6a2d7e4e67d9877e85773fba9ba6419025cbeb4";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   nativeBuildInputs = [ pytest ];
   propagatedBuildInputs = [ urllib3 idna chardet certifi ];
diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index c4ff18697e56..8e12821d37d9 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -55,6 +55,11 @@ in buildPythonPackage rec {
   preBuild = lib.strings.optionalString (!stdenv.hostPlatform.isWindows) ''
     export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   pipInstallFlags = [ "--ignore-installed" ];
 
diff --git a/pkgs/development/python-modules/simplejson/default.nix b/pkgs/development/python-modules/simplejson/default.nix
index fe08f5bbe2e5..cf2d1978710e 100644
--- a/pkgs/development/python-modules/simplejson/default.nix
+++ b/pkgs/development/python-modules/simplejson/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , stdenv
 , pytest
+, python
 }:
 
 buildPythonPackage rec {
@@ -24,6 +25,11 @@ buildPythonPackage rec {
   checkPhase = ''
     PYTHONWARNINGS="ignore" pytest simplejson/tests
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = {
     description = "A simple, fast, extensible JSON encoder/decoder for Python";
diff --git a/pkgs/development/python-modules/six/default.nix b/pkgs/development/python-modules/six/default.nix
index 46f7f6d38b6b..66894b21e7b9 100644
--- a/pkgs/development/python-modules/six/default.nix
+++ b/pkgs/development/python-modules/six/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, python
 , pytest
 }:
 
@@ -18,6 +19,11 @@ buildPythonPackage rec {
   checkPhase = ''
     py.test test_six.py
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   # To prevent infinite recursion with pytest
   doCheck = false;
diff --git a/pkgs/development/python-modules/snowballstemmer/default.nix b/pkgs/development/python-modules/snowballstemmer/default.nix
index c546fefcf503..d0f66c1114a4 100644
--- a/pkgs/development/python-modules/snowballstemmer/default.nix
+++ b/pkgs/development/python-modules/snowballstemmer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, PyStemmer, fetchPypi }:
+{ stdenv, python, buildPythonPackage, PyStemmer, fetchPypi }:
 
 buildPythonPackage rec {
   pname = "snowballstemmer";
@@ -12,6 +12,12 @@ buildPythonPackage rec {
   # No tests included
   doCheck = false;
 
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
+
   propagatedBuildInputs = [ PyStemmer ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 9c7d699d20f0..393bd9bee763 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage rec {
     sha256 = "19a28nsb0w4bs6k8rdfyk6vzrcwdpvhs2wq77rgpmww59yvndrz6";
   };
   LC_ALL = "en_US.UTF-8";
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   checkInputs = [ pytest ];
   buildInputs = [ simplejson mock glibcLocales html5lib ] ++ lib.optional (pythonOlder "3.4") enum34;
diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 1efebed98721..3d24d4060a67 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage {
     new_rpath=$(sed "s#${py}#${python}#g" <<< "$old_rpath" )
     patchelf --set-rpath $new_rpath $out/${py.sitePackages}/_tkinter*
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${py.sitePackages}";
+    };
+  };
 
   meta = py.meta;
 
diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 102cf0fed574..0fcae34eadaf 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -37,6 +37,11 @@ buildPythonPackage rec {
   checkPhase = ''
     ${python.interpreter} -m unittest discover *_test.py
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   src = fetchPypi {
     inherit pname sha256 version;
diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 5abf99670c19..5e9cf5d2932f 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ stdenv, buildPythonPackage, fetchPypi, python
 , pytest, mock, tornado, pyopenssl, cryptography
 , idna, certifi, ipaddress, pysocks }:
 
@@ -10,6 +10,11 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "87716c2d2a7121198ebcb7ce7cccf6ce5e9ba539041cfbaeecfb641dc0bf6acc";
   };
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   NOSE_EXCLUDE = stdenv.lib.concatStringsSep "," [
     "test_headers" "test_headerdict" "test_can_validate_ip_san" "test_delayed_body_read_timeout"
diff --git a/pkgs/development/python-modules/whoosh/default.nix b/pkgs/development/python-modules/whoosh/default.nix
index e203cdb29344..4fa4ed10523f 100644
--- a/pkgs/development/python-modules/whoosh/default.nix
+++ b/pkgs/development/python-modules/whoosh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest }:
+{ stdenv, buildPythonPackage, fetchPypi, pytest, python }:
 
 buildPythonPackage rec {
   pname = "Whoosh";
@@ -19,6 +19,11 @@ buildPythonPackage rec {
     # FIXME: test_minimize_dfa fails on python 3.6
     py.test -k "not test_timelimit and not test_minimize_dfa"
   '';
+  passthru = {
+    propagateEnv = {
+      PYTHONPATH = "@out@/${python.sitePackages}";
+    };
+  };
 
   meta = with stdenv.lib; {
     description = "Fast, pure-Python full text indexing, search, and spell
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98414a12966f..6a7fcc616622 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21195,15 +21195,37 @@ in
 
   pianobooster = qt5.callPackage ../applications/audio/pianobooster { };
 
+  test-new-py-env = wrapGeneric python3 {
+    linkByEnv = {
+      PYTHONPATH = "linkPkg";
+    };
+    extraPkgs = with python3.pkgs; [
+      # Not how when you use matplot with and without qt, the environment
+      # calculated in `result/bin/python` has QT_PLUGIN_PATH and other env
+      # vars.
+
+      # matplotlib
+      (matplotlib.override {
+        enableQt = true;
+      })
+    ];
+  };
+  test-old-py-env = python3.withPackages(ps: with ps; [
+    (matplotlib.override {
+      enableQt = true;
+    })
+  ]);
+
   picard-oldy-wrapped = callPackage ../applications/audio/picard { };
 
   picard-newly-wrapped = wrapGeneric (
     (picard-oldy-wrapped.override {
-    qt5 = qt5 // {
-      wrapQtAppsHook = null;
-    };
+      qt5 = qt5 // {
+        wrapQtAppsHook = null;
+      };
     }).overrideAttrs(oldAttrs: {
       preFixup = "";
+      dontWrapPythonPrograms = true;
     })
   ) { };
 
