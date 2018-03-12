From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] One more restructuring; also some initial documentation
Date: Mon, 12 Mar 2018 02:06:14 +0000
Message-ID: <36842.patch.5cc7509a4920@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/5cc7509a492026dc0f528e36872960479bb69755
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/README.md                               | 11 +++
 tests/composer.nix                            | 29 ++++++++
 tests/coreutils.nix                           |  8 ++-
 tests/default.nix                             | 37 ++++------
 tests/evince.nix                              | 15 ++--
 tests/imagemagick/pdf.nix                     |  6 +-
 tests/lib/dbus.sh                             | 14 ----
 tests/lib/default.nix                         | 72 -------------------
 tests/lib/ratpoison.sh                        |  5 --
 tests/lib/x.sh                                |  9 ---
 tests/libreoffice.nix                         | 15 ++--
 tests/temporary-helpers/check-executables.nix | 31 ++++++++
 tests/temporary-helpers/dbus.sh               | 14 ++++
 tests/temporary-helpers/fmbt.nix              | 30 ++++++++
 tests/temporary-helpers/ratpoison.sh          | 13 ++++
 tests/temporary-helpers/with-dbus.nix         |  5 ++
 tests/temporary-helpers/with-fonts.nix        |  8 +++
 tests/temporary-helpers/with-home.nix         |  4 ++
 tests/temporary-helpers/with-ratpoison.nix    | 13 ++++
 tests/temporary-helpers/with-x.nix            | 13 ++++
 tests/temporary-helpers/x.sh                  |  9 +++
 tests/texlive/pdflatex.nix                    | 17 -----
 tests/texlive/texlive.nix                     | 19 +++++
 tests/texlive/xelatex.nix                     | 22 ------
 tests/zathura.nix                             | 15 ++--
 25 files changed, 247 insertions(+), 187 deletions(-)
 create mode 100644 tests/README.md
 create mode 100644 tests/composer.nix
 delete mode 100644 tests/lib/dbus.sh
 delete mode 100644 tests/lib/default.nix
 delete mode 100644 tests/lib/ratpoison.sh
 delete mode 100644 tests/lib/x.sh
 create mode 100644 tests/temporary-helpers/check-executables.nix
 create mode 100644 tests/temporary-helpers/dbus.sh
 create mode 100644 tests/temporary-helpers/fmbt.nix
 create mode 100644 tests/temporary-helpers/ratpoison.sh
 create mode 100644 tests/temporary-helpers/with-dbus.nix
 create mode 100644 tests/temporary-helpers/with-fonts.nix
 create mode 100644 tests/temporary-helpers/with-home.nix
 create mode 100644 tests/temporary-helpers/with-ratpoison.nix
 create mode 100644 tests/temporary-helpers/with-x.nix
 create mode 100644 tests/temporary-helpers/x.sh
 delete mode 100644 tests/texlive/pdflatex.nix
 create mode 100644 tests/texlive/texlive.nix
 delete mode 100644 tests/texlive/xelatex.nix

diff --git a/tests/README.md b/tests/README.md
new file mode 100644
index 000000000000..de564da54cce
--- /dev/null
+++ b/tests/README.md
@@ -0,0 +1,11 @@
+These are experimental standalone Nixpkgs test. Everything is still 
+subject to change. You can `nix-build --no-out-link ./default.nix` to
+run all the tests.
+
+While it is certain that the helpers in `./temporary-helpers/` will
+change, they show how to provide DBus and fonts to the applications that
+need them, as well as how to use fMBT to manipulate the GUIs.
+
+WARNING: everything is still unstable, and _no_ consideration will be
+given to any code outside this directory that tries to use the tests,
+unless an _explicit_ promise otherwise has been given.
diff --git a/tests/composer.nix b/tests/composer.nix
new file mode 100644
index 000000000000..dc4b4ea58eec
--- /dev/null
+++ b/tests/composer.nix
@@ -0,0 +1,29 @@
+{ pkgs ? import ../. {} }:
+let
+  callPackage = pkgs.callPackage;
+in
+rec {
+  maxima = callPackage ./maxima.nix {};
+  libreoffice = callPackage ./libreoffice.nix {
+    
+  };
+  libreoffice-executables = import ./temporary-helpers/check-executables.nix {
+    package = pkgs.libreoffice;
+  };
+
+  coreutils = callPackage ./coreutils.nix {};
+  coreutils-versions = coreutils.versions;
+  coreutils-exit-codes = coreutils.exit-codes;
+
+  pdflatex = callPackage ./texlive/texlive.nix { texCommand = "pdflatex"; };
+  xelatex = callPackage ./texlive/texlive.nix { texCommand = "xelatex"; };
+
+  imagemagick-pdf = callPackage ./imagemagick/pdf.nix {};
+
+  zathura = callPackage ./zathura.nix {
+    pdfTest = imagemagick-pdf;
+  };
+  evince = callPackage ./evince.nix {
+    pdfTest = imagemagick-pdf;
+  };
+}
diff --git a/tests/coreutils.nix b/tests/coreutils.nix
index 5f22619ffa5a..45a018b9c790 100644
--- a/tests/coreutils.nix
+++ b/tests/coreutils.nix
@@ -1,10 +1,12 @@
-{ checkAllExecutables, coreutils }:
+{ coreutils }:
 {
-  versions = checkAllExecutables coreutils {
+  versions = import ./temporary-helpers/check-executables.nix {
+    package = coreutils;
     skipRegexp = "(false|test)";
     outputRegexp = "(GNU coreutils|Free Software Foundation)";
   };
-  exit-codes = checkAllExecutables coreutils {
+  exit-codes = import ./temporary-helpers/check-executables.nix {
+    package = coreutils;
     outputRegexp = null;
   };
 }
diff --git a/tests/default.nix b/tests/default.nix
index c095568339e8..37cf2f55e6fc 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -1,26 +1,13 @@
-{ pkgs ? import ../. {} }:
-rec {
-  test-lib = import ./lib { inherit pkgs; };
-
-  callTest = pkgs.newScope test-lib;
-
-  maxima = callTest ./maxima.nix {};
-  libreoffice = callTest ./libreoffice.nix {};
-  libreoffice-executables = test-lib.checkAllExecutables pkgs.libreoffice {};
-
-  coreutils = callTest ./coreutils.nix {};
-  coreutils-versions = coreutils.versions;
-  coreutils-exit-codes = coreutils.exit-codes;
-
-  pdflatex = callTest ./texlive/pdflatex.nix {};
-  xelatex = callTest ./texlive/xelatex.nix {};
-
-  imagemagick-pdf = callTest ./imagemagick/pdf.nix {};
-
-  zathura = callTest ./zathura.nix {
-    pdfTest = imagemagick-pdf;
-  };
-  evince = callTest ./evince.nix {
-    pdfTest = imagemagick-pdf;
-  };
+{ pkgs ? import ../default.nix {} }:
+with import ./composer.nix { inherit pkgs; };
+{
+  inherit
+    maxima 
+    libreoffice libreoffice-executables
+    coreutils-versions coreutils-exit-codes
+    pdflatex xelatex
+    imagemagick-pdf
+    zathura
+    evince
+    ;
 }
diff --git a/tests/evince.nix b/tests/evince.nix
index ff0512baac60..5bddd4ecd5aa 100644
--- a/tests/evince.nix
+++ b/tests/evince.nix
@@ -1,18 +1,21 @@
-{ runCommand, withRatpoison, withDBus, withHome, withFonts, fmbtRun, evince, pdfTest }:
+{ runCommand, evince, pdfTest }:
+with import ./temporary-helpers/fmbt.nix {};
 runCommand "test-evince" {
   buildInputs = [
-    (withRatpoison {}) withDBus withHome (withFonts [])
+    (import ./temporary-helpers/with-dbus.nix {})
+    (import ./temporary-helpers/with-ratpoison.nix {})
+    (import ./temporary-helpers/with-home.nix {})
+    (import ./temporary-helpers/with-fonts.nix {})
     evince
   ];
 } ''
   evince "${pdfTest}/text.pdf" &
-  while ! ratpoison -c windows | grep -i text; do sleep 1; done
+  waitWindow text
+
   ${fmbtRun ''
     assert(screen.waitOcrText("${pdfTest.text}",match=1,
       area=[0.0,0.0,1.0,1.0]))
   ''}
 
-  mkdir -p "$out"/share/
-  cp -r screenshots "$out/share"
-  exit 0
+  ${copyScreenshots}
 ''
diff --git a/tests/imagemagick/pdf.nix b/tests/imagemagick/pdf.nix
index 7dd3c4bee15f..5d24ed6c1731 100644
--- a/tests/imagemagick/pdf.nix
+++ b/tests/imagemagick/pdf.nix
@@ -1,6 +1,8 @@
-{ imagemagick, runCommand, text ? "Just a test string", makeFontsConf, lib, tesseract, ghostscript, withFonts }:
+{ imagemagick, runCommand, text ? "Just a test string", lib, tesseract, ghostscript }:
 runCommand "imagemagick-pdf-test" {
-  buildInputs = [ imagemagick tesseract (withFonts []) ghostscript];
+  buildInputs = [ imagemagick tesseract ghostscript
+    (import ../temporary-helpers/with-fonts.nix {})
+    ];
   passthru = {
     inherit text;
   };
diff --git a/tests/lib/dbus.sh b/tests/lib/dbus.sh
deleted file mode 100644
index 7500c9cb645a..000000000000
--- a/tests/lib/dbus.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-mytmp="${TMPDIR:-/tmp}/temporary-bus-$(id -u)/"
-mkdir -p "$mytmp"
-dbusdir="$(mktemp -d -p "$mytmp")"
-echo "$dbusdir" >&2
-cat "@dbus@/share/dbus-1/system.conf" |
-        grep -v '[<]user[>]messagebus' > "$dbusdir/system.conf"
-"@dbus@"/bin/dbus-daemon --nopidfile --nofork \
-        --config-file "@dbus@"/share/dbus-1/session.conf \
-        --address "unix:path=$dbusdir/session"  >&2 &
-"@dbus@"/bin/dbus-daemon --nopidfile --nofork \
-        --config-file "$dbusdir/system.conf" \
-        --address "unix:path=$dbusdir/system" >&2 &
-export DBUS_SESSION_BUS_ADDRESS="unix:path=$dbusdir/session"
-export DBUS_SYSTEM_BUS_ADDRESS="unix:path=$dbusdir/system"
diff --git a/tests/lib/default.nix b/tests/lib/default.nix
deleted file mode 100644
index b1657cda4db4..000000000000
--- a/tests/lib/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ pkgs }:
-rec {
-  inherit (pkgs) lib runCommand makeSetupHook;
-  maybeCall = value: args:
-    if builtins.isFunction value then (value args) else value;
-
-  withDBus = makeSetupHook {
-    substitutions = {
-      inherit (pkgs) dbus;
-    };
-  } ./dbus.sh;
-  withX = { display ? 27, dpi ? 150, geometry ? "800x600" }:
-    makeSetupHook {
-      substitutions = {
-        inherit (pkgs) xdummy;
-        inherit (pkgs.xorg) xrandr xrdb;
-        inherit display geometry dpi;
-      };
-    } ./x.sh;
-  withRatpoison = xArgs: makeSetupHook {
-    deps = [pkgs.ratpoison];
-    substitutions = {
-      inherit (pkgs) ratpoison;
-      withX = (withX xArgs);
-    };
-  } ./ratpoison.sh;
-  withFonts = fonts: makeSetupHook {} (pkgs.writeText "font-hook.sh" ''
-    export FONTCONFIG_FILE="${pkgs.makeFontsConf {
-      fontDirectories = maybeCall fonts pkgs;
-    }}"
-  '');
-  withHome = makeSetupHook {} (pkgs.writeText "home-hook.sh" ''
-    export HOME="$PWD/home"; mkdir "$HOME"
-  '');
-
-  fmbtHeader = ''
-    import os
-    import sys
-    import fmbtx11
-    import time
-
-    screen = fmbtx11.Screen()
-    screen.refreshScreenshot()
-  '';
-  fmbtRun = code: ''
-    "${lib.getBin pkgs.fmbt}/bin/fmbt-python" \
-      -c ${lib.escapeShellArg fmbtHeader}${lib.escapeShellArg code}
-  '';
-
-  checkAllExecutables = package: {
-    flags ? "--version", outputRegexp ? "."
-    , skipRegexp ? "^$", includeRegexp ? ".*"
-    , checkExitCode ? "test $exitCode -lt 126 || test $exitCode -gt 160"
-  }: 
-  runCommand "${package.name}-executable-check" {} ''
-    mkdir "$out"
-    for i in "${package}"/bin/*; do
-      if echo "$i" | grep -E ${lib.escapeShellArg includeRegexp} |
-            grep -Ev ${lib.escapeShellArg skipRegexp}; then
-        ${ if outputRegexp != null then ''
-          "$i" ${flags} | grep -E ${lib.escapeShellArg outputRegexp} |
-            tee "$out/$(basename "$i")"
-        '' else ""}
-        ${ if checkExitCode != null then ''
-          exitCode="$(( "$i" ${flags} &> /dev/null && echo 0; ) || echo $?; )"
-          echo exit code: $exitCode
-          ${checkExitCode}
-        '' else ""}
-      fi
-    done
-  '';
-}
diff --git a/tests/lib/ratpoison.sh b/tests/lib/ratpoison.sh
deleted file mode 100644
index f196a067a0a0..000000000000
--- a/tests/lib/ratpoison.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-source @withX@/nix-support/setup-hook
-
-@ratpoison@/bin/ratpoison &
-
-while ! ( @ratpoison@/bin/ratpoison -c windows & sleep 0.5; kill %1; ) | grep .; do :; done
diff --git a/tests/lib/x.sh b/tests/lib/x.sh
deleted file mode 100644
index d5e3c74a50a7..000000000000
--- a/tests/lib/x.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-export DISPLAY=":@display@"
-@xdummy@/bin/xdummy "$DISPLAY" &
-while ! @xrandr@/bin/xrandr -q; do
-  sleep 1;
-done
-
-@xrandr@/bin/xrandr --output default --mode "@geometry@"
-@xrandr@/bin/xrandr --dpi "@dpi@"
-echo Xft.dpi:"@dpi@" | @xrdb@/bin/xrdb -
diff --git a/tests/libreoffice.nix b/tests/libreoffice.nix
index 9f20d407e2d2..99b3f7161f8e 100644
--- a/tests/libreoffice.nix
+++ b/tests/libreoffice.nix
@@ -1,4 +1,4 @@
-{ runCommand, withDBus, withRatpoison, withHome, fmbtRun, libreoffice }:
+{ runCommand, libreoffice }:
 let
   fmbtScripts = {
     startSpreadsheet = ''
@@ -13,16 +13,19 @@ let
     '';
   };
 in
+with import ./temporary-helpers/fmbt.nix {};
 runCommand "test-libreoffice" {
-  buildInputs = [ withDBus (withRatpoison {}) withHome libreoffice ];
+  buildInputs = [
+          (import ./temporary-helpers/with-dbus.nix {})
+          (import ./temporary-helpers/with-ratpoison.nix {})
+          (import ./temporary-helpers/with-home.nix {})
+          libreoffice ];
 } ''
   soffice &
-  while ! ratpoison -c "windows %c" | grep -i libreoffice; do sleep 1; done
+  waitWindow libreoffice "%c"
 
   ${fmbtRun fmbtScripts.startSpreadsheet}
   ratpoison -c windows | grep "Calc"
 
-  mkdir -p "$out"/share/
-  cp -r screenshots "$out/share"
-  exit 0
+  ${copyScreenshots}
 ''
diff --git a/tests/temporary-helpers/check-executables.nix b/tests/temporary-helpers/check-executables.nix
new file mode 100644
index 000000000000..f5bbe2b65124
--- /dev/null
+++ b/tests/temporary-helpers/check-executables.nix
@@ -0,0 +1,31 @@
+# an example helper to try running all the executables of a package
+# 
+# flags: pass these flags to each executable
+# outputRegexp: a regexp to validate the output; must match at least one line
+# skipRegexp, includeRegexp: the regexps to select the executables to test
+# checkExitCode: shell code to verify that the exit code is acceptable;
+#     default is to check that the exit code is non-special
+{ pkgs ? import ../../default.nix {} 
+, package
+, flags ? "--version", outputRegexp ? "."
+, skipRegexp ? "^$", includeRegexp ? ".*"
+, checkExitCode ? "test $exitCode -lt 126 || test $exitCode -gt 160"
+}:
+let _package = pkgs.lib.optCall package pkgs; in
+pkgs.runCommand "${_package.name}-executable-check" {} ''
+  mkdir "$out"
+  for i in "${_package}"/bin/*; do
+    if echo "$i" | grep -E ${pkgs.lib.escapeShellArg includeRegexp} |
+          grep -Ev ${pkgs.lib.escapeShellArg skipRegexp}; then
+      ${ if outputRegexp != null then ''
+        "$i" ${flags} | grep -E ${pkgs.lib.escapeShellArg outputRegexp} |
+          tee "$out/$(basename "$i")"
+      '' else ""}
+      ${ if checkExitCode != null then ''
+        exitCode="$(( "$i" ${flags} &> /dev/null && echo 0; ) || echo $?; )"
+        echo exit code: $exitCode
+        ${checkExitCode}
+      '' else ""}
+    fi
+  done
+''
diff --git a/tests/temporary-helpers/dbus.sh b/tests/temporary-helpers/dbus.sh
new file mode 100644
index 000000000000..7500c9cb645a
--- /dev/null
+++ b/tests/temporary-helpers/dbus.sh
@@ -0,0 +1,14 @@
+mytmp="${TMPDIR:-/tmp}/temporary-bus-$(id -u)/"
+mkdir -p "$mytmp"
+dbusdir="$(mktemp -d -p "$mytmp")"
+echo "$dbusdir" >&2
+cat "@dbus@/share/dbus-1/system.conf" |
+        grep -v '[<]user[>]messagebus' > "$dbusdir/system.conf"
+"@dbus@"/bin/dbus-daemon --nopidfile --nofork \
+        --config-file "@dbus@"/share/dbus-1/session.conf \
+        --address "unix:path=$dbusdir/session"  >&2 &
+"@dbus@"/bin/dbus-daemon --nopidfile --nofork \
+        --config-file "$dbusdir/system.conf" \
+        --address "unix:path=$dbusdir/system" >&2 &
+export DBUS_SESSION_BUS_ADDRESS="unix:path=$dbusdir/session"
+export DBUS_SYSTEM_BUS_ADDRESS="unix:path=$dbusdir/system"
diff --git a/tests/temporary-helpers/fmbt.nix b/tests/temporary-helpers/fmbt.nix
new file mode 100644
index 000000000000..91cf77dae59b
--- /dev/null
+++ b/tests/temporary-helpers/fmbt.nix
@@ -0,0 +1,30 @@
+# an example wrapper around Intel free Model-Based Testing tool to provide
+# GUI manipulation with OCR
+#
+# fmbtRun is a Nix function to generate shell code that runs the specified
+#   test description in Python (after inistialising fmbt screen capture)
+# copyScreenshots is just a small piece of shell code to copy the screenshots
+#   taken by fmbt during the test
+{ pkgs ? import ../../default.nix {} }:
+pkgs.lib.makeExtensible (self: with self; {
+  tesseract = pkgs.tesseract;
+  fmbt = pkgs.fmbt.override {inherit tesseract; };
+
+  fmbtHeader = ''
+    import os
+    import sys
+    import fmbtx11
+    import time
+
+    screen = fmbtx11.Screen()
+    screen.refreshScreenshot()
+  '';
+  fmbtRun = code: ''
+    "${pkgs.lib.getBin fmbt}/bin/fmbt-python" \
+      -c ${pkgs.lib.escapeShellArg fmbtHeader}${pkgs.lib.escapeShellArg code}
+  '';
+  copyScreenshots = ''
+    mkdir -p "$out"/share/
+    cp -r screenshots "$out/share"
+  '';
+})
diff --git a/tests/temporary-helpers/ratpoison.sh b/tests/temporary-helpers/ratpoison.sh
new file mode 100644
index 000000000000..f85b87ea898f
--- /dev/null
+++ b/tests/temporary-helpers/ratpoison.sh
@@ -0,0 +1,13 @@
+source @withX@/nix-support/setup-hook
+
+@ratpoison@/bin/ratpoison &
+
+while ! ( @ratpoison@/bin/ratpoison -c windows & sleep 0.5; kill %1; ) | grep .; do :; done
+
+waitWindow () {
+  name="$1"; shift       
+  while ! ratpoison -c "windows $@" | grep -iE "$name"; do
+    echo still waiting for "$name"
+    sleep 1;
+  done
+}
diff --git a/tests/temporary-helpers/with-dbus.nix b/tests/temporary-helpers/with-dbus.nix
new file mode 100644
index 000000000000..dd209bfb7674
--- /dev/null
+++ b/tests/temporary-helpers/with-dbus.nix
@@ -0,0 +1,5 @@
+# an example helper to provide DBus sessions
+{ pkgs ? import ../../default.nix {} }:
+pkgs.makeSetupHook {
+  substitutions = { inherit (pkgs) dbus; };
+} ./dbus.sh
diff --git a/tests/temporary-helpers/with-fonts.nix b/tests/temporary-helpers/with-fonts.nix
new file mode 100644
index 000000000000..aa7b8adaa30d
--- /dev/null
+++ b/tests/temporary-helpers/with-fonts.nix
@@ -0,0 +1,8 @@
+# an example heler to provide fonts.conf
+{ pkgs ? import ../../default.nix {}, fonts ? [] }:
+pkgs.makeSetupHook {} (pkgs.writeText "home-hook.sh"
+  ''
+    export FONTCONFIG_FILE="${pkgs.makeFontsConf {
+      fontDirectories = pkgs.lib.optCall fonts pkgs;
+    }}"
+  '')
diff --git a/tests/temporary-helpers/with-home.nix b/tests/temporary-helpers/with-home.nix
new file mode 100644
index 000000000000..b125d7290924
--- /dev/null
+++ b/tests/temporary-helpers/with-home.nix
@@ -0,0 +1,4 @@
+# an example helper to set HOME
+{ pkgs ? import ../../default.nix {} }:
+pkgs.makeSetupHook {} (pkgs.writeText "home-hook.sh"
+  ''export HOME="$PWD/home"; mkdir -p "$HOME";'')
diff --git a/tests/temporary-helpers/with-ratpoison.nix b/tests/temporary-helpers/with-ratpoison.nix
new file mode 100644
index 000000000000..86d26e9a83f6
--- /dev/null
+++ b/tests/temporary-helpers/with-ratpoison.nix
@@ -0,0 +1,13 @@
+# an example helper to start ratpoison so that there is some window management
+#
+# passes the arguments to with-x.nix
+# also defines waitWindow that waits until the window list contains a line
+#   matching the given regular expression (case-insensitive)
+args@{ pkgs ? import ../.. {}, ... }:
+pkgs.makeSetupHook {
+  deps = [pkgs.ratpoison];
+  substitutions = {
+    inherit (pkgs) ratpoison;
+    withX = (import ./with-x.nix args);
+  };
+} ./ratpoison.sh
diff --git a/tests/temporary-helpers/with-x.nix b/tests/temporary-helpers/with-x.nix
new file mode 100644
index 000000000000..5c0bbe730ea2
--- /dev/null
+++ b/tests/temporary-helpers/with-x.nix
@@ -0,0 +1,13 @@
+# an example helper to run X inside the build sandbox
+#
+# display is the number of X DISPLAY; shouldn't matter inside the sandbox
+# dpi and geometry are used to configure the virtual display
+{ pkgs ? import ../../default.nix {}
+, display ? 27, dpi ? 150, geometry ? "800x600" }:
+pkgs.makeSetupHook {
+  substitutions = {
+    inherit (pkgs) xdummy;
+    inherit (pkgs.xorg) xrandr xrdb;
+    inherit display geometry dpi;
+  };
+} ./x.sh
diff --git a/tests/temporary-helpers/x.sh b/tests/temporary-helpers/x.sh
new file mode 100644
index 000000000000..d5e3c74a50a7
--- /dev/null
+++ b/tests/temporary-helpers/x.sh
@@ -0,0 +1,9 @@
+export DISPLAY=":@display@"
+@xdummy@/bin/xdummy "$DISPLAY" &
+while ! @xrandr@/bin/xrandr -q; do
+  sleep 1;
+done
+
+@xrandr@/bin/xrandr --output default --mode "@geometry@"
+@xrandr@/bin/xrandr --dpi "@dpi@"
+echo Xft.dpi:"@dpi@" | @xrdb@/bin/xrdb -
diff --git a/tests/texlive/pdflatex.nix b/tests/texlive/pdflatex.nix
deleted file mode 100644
index b1b3c0a2e981..000000000000
--- a/tests/texlive/pdflatex.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ substituteAll, texlive, poppler_utils, runCommand, lib, text ? "Just a test string" }:
-runCommand "test-pdflatex" {
-  buildInputs = [
-    (texlive.combine {inherit (texlive) scheme-small; }) poppler_utils
-  ];
-  inherit text;
-  passthru = {
-    inherit text;
-  };
-} ''
-  substituteAll ${./pdflatex.tex} text.tex
-  pdflatex text.tex
-  mkdir -p "$out"
-  cp text.pdf "$out/"
-  pdftotext "$out/text.pdf" "$out/text-check.txt"
-  grep -F ${lib.escapeShellArg text} "$out/text-check.txt"
-''
diff --git a/tests/texlive/texlive.nix b/tests/texlive/texlive.nix
new file mode 100644
index 000000000000..8394cead8beb
--- /dev/null
+++ b/tests/texlive/texlive.nix
@@ -0,0 +1,19 @@
+{ substituteAll, texlive, poppler_utils, runCommand, lib
+, text ? "Just a test string", texCommand }:
+runCommand "test-${texCommand}" {
+  buildInputs = [
+    (texlive.combine {inherit (texlive) scheme-small; }) poppler_utils
+    (import ../temporary-helpers/with-fonts.nix {})
+  ];
+  inherit text;
+  passthru = {
+    inherit text;
+  };
+} ''
+  substituteAll "${./.}/${texCommand}.tex" text.tex
+  ${texCommand} text.tex
+  mkdir -p "$out"
+  cp text.pdf "$out/"
+  pdftotext "$out/text.pdf" "$out/text-check.txt"
+  grep -F ${lib.escapeShellArg text} "$out/text-check.txt"
+''
diff --git a/tests/texlive/xelatex.nix b/tests/texlive/xelatex.nix
deleted file mode 100644
index d7d516c29e4d..000000000000
--- a/tests/texlive/xelatex.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ substituteAll, texlive, poppler_utils, imagemagick, tesseract, ghostscript, withFonts, runCommand, lib, text ? "Just a test string" }:
-runCommand "test-xelatex" {
-  buildInputs = [
-    (texlive.combine {inherit (texlive) scheme-small; })
-    (withFonts [])
-    poppler_utils imagemagick tesseract ghostscript
-  ];
-  inherit text;
-  passthru = {
-    inherit text;
-  };
-} ''
-  substituteAll ${./xelatex.tex} text.tex
-  xelatex text.tex
-  mkdir -p "$out"
-  cp text.pdf "$out/"
-  pdftotext "$out/text.pdf" "$out/text-check.txt"
-  grep -F ${lib.escapeShellArg text} "$out/text-check.txt"
-
-  convert -density 300 "$out/text.pdf" "$out/text-check.png"
-  tesseract -l eng "$out/text-check.png" stdout | grep -F ${lib.escapeShellArg text}
-''
diff --git a/tests/zathura.nix b/tests/zathura.nix
index f8e8780e6c04..cbebf6e0a890 100644
--- a/tests/zathura.nix
+++ b/tests/zathura.nix
@@ -1,19 +1,22 @@
-{ runCommand, withRatpoison, withDBus, withHome, withFonts, fmbtRun, zathura, pdfTest }:
+{ runCommand, zathura, pdfTest }:
+with import ./temporary-helpers/fmbt.nix {};
 runCommand "test-zathura" {
   buildInputs = [
-    (withRatpoison {}) withDBus withHome (withFonts [])
+    (import ./temporary-helpers/with-dbus.nix {})
+    (import ./temporary-helpers/with-ratpoison.nix {})
+    (import ./temporary-helpers/with-home.nix {})
+    (import ./temporary-helpers/with-fonts.nix {})
     zathura
   ];
 } ''
   zathura "${pdfTest}/text.pdf" &
-  while ! ratpoison -c windows | grep -i text; do sleep 1; done
+  waitWindow text
+  
   ${fmbtRun ''
     screen.type("200=9999k9999h")
     assert(screen.waitOcrText("${pdfTest.text}",match=1,
       area=[0.0,0.0,1.0,1.0]))
   ''}
 
-  mkdir -p "$out"/share/
-  cp -r screenshots "$out/share"
-  exit 0
+  ${copyScreenshots}
 ''
