From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] tests: factor out a few helpers as setup hooks, add pdf test
Date: Mon, 12 Mar 2018 02:06:08 +0000
Message-ID: <36842.patch.24d1b313e664@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/24d1b313e66484abb547ad46dadf70340638c519
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/data/latex-file.tex | 10 ++++++
 tests/default.nix         | 10 ++++++
 tests/latex-zathura.nix   | 22 ++++++++++++
 tests/lib/dbus.sh         | 14 ++++++++
 tests/lib/default.nix     | 49 +++++++++++++++++++++++++
 tests/lib/ratpoison.sh    |  5 +++
 tests/lib/x.sh            |  9 +++++
 tests/libreoffice.nix     | 76 +++++----------------------------------
 tests/maxima.nix          |  2 +-
 9 files changed, 128 insertions(+), 69 deletions(-)
 create mode 100644 tests/data/latex-file.tex
 create mode 100644 tests/default.nix
 create mode 100644 tests/latex-zathura.nix
 create mode 100644 tests/lib/dbus.sh
 create mode 100644 tests/lib/default.nix
 create mode 100644 tests/lib/ratpoison.sh
 create mode 100644 tests/lib/x.sh

diff --git a/tests/data/latex-file.tex b/tests/data/latex-file.tex
new file mode 100644
index 000000000000..ec9c31400800
--- /dev/null
+++ b/tests/data/latex-file.tex
@@ -0,0 +1,10 @@
+\documentclass[a4paper]{article}
+
+\begin{document}
+
+\LARGE
+
+Test LaTeX content
+
+\end{document}
+
diff --git a/tests/default.nix b/tests/default.nix
new file mode 100644
index 000000000000..9f928bea5491
--- /dev/null
+++ b/tests/default.nix
@@ -0,0 +1,10 @@
+{ pkgs ? import ../. {} }:
+rec {
+  test-lib = import ./lib { inherit pkgs; };
+
+  callTest = pkgs.newScope test-lib;
+
+  maxima = callTest ./maxima.nix {};
+  libreoffice = callTest ./libreoffice.nix {};
+  pdf = callTest ./latex-zathura.nix {};
+}
diff --git a/tests/latex-zathura.nix b/tests/latex-zathura.nix
new file mode 100644
index 000000000000..a08861003e0a
--- /dev/null
+++ b/tests/latex-zathura.nix
@@ -0,0 +1,22 @@
+{ runCommand, withRatpoison, withDBus, withHome, fmbtRun, zathura, texlive }:
+runCommand "test-latex-zathura" {
+  buildInputs = [
+    (withRatpoison {}) withDBus withHome
+    zathura
+    (texlive.combine { inherit (texlive) scheme-small; })
+  ]; 
+} ''
+  cp "${./data/latex-file.tex}" latex-file.tex
+  pdflatex latex-file.tex
+  zathura ./latex-file.pdf &
+  while ! ratpoison -c windows | grep -i latex-file; do sleep 1; done
+  ${fmbtRun ''
+    screen.type("200=999999k999999h")
+    assert(screen.waitOcrText("Test LaTeX content",match=1,
+      area=[0.0,0.0,1.0,1.0]))
+  ''}
+
+  mkdir -p "$out"/share/
+  cp -r screenshots "$out/share"
+  exit 0
+''
diff --git a/tests/lib/dbus.sh b/tests/lib/dbus.sh
new file mode 100644
index 000000000000..7500c9cb645a
--- /dev/null
+++ b/tests/lib/dbus.sh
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
diff --git a/tests/lib/default.nix b/tests/lib/default.nix
new file mode 100644
index 000000000000..940c1838c695
--- /dev/null
+++ b/tests/lib/default.nix
@@ -0,0 +1,49 @@
+{ pkgs }:
+rec {
+  inherit (pkgs) lib runCommand makeSetupHook;
+  maybeCall = value: args:
+    if builtins.isFunction value then (value args) else value;
+
+  withDBus = makeSetupHook {
+    substitutions = {
+      inherit (pkgs) dbus;
+    };
+  } ./dbus.sh;
+  withX = { display ? 27, dpi ? 150, geometry ? "800x600" }:
+    makeSetupHook {
+      substitutions = {
+        inherit (pkgs) xdummy;
+        inherit (pkgs.xorg) xrandr xrdb;
+        inherit display geometry dpi;
+      };
+    } ./x.sh;
+  withRatpoison = xArgs: makeSetupHook {
+    deps = [pkgs.ratpoison];
+    substitutions = {
+      inherit (pkgs) ratpoison;
+      withX = (withX xArgs);
+    };
+  } ./ratpoison.sh;
+  withFonts = fonts: makeSetupHook {} (pkgs.writeText "font-hook.sh" ''
+    export FONTCONFIG_FILE="${pkgs.makeFontsConf {
+      fontDirectories = maybeCall fonts pkgs;
+    }}"
+  '');
+  withHome = makeSetupHook {} (pkgs.writeText "home-hook.sh" ''
+    export HOME="$PWD/home"; mkdir "$HOME"
+  '');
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
+    "${lib.getBin pkgs.fmbt}/bin/fmbt-python" \
+      -c ${lib.escapeShellArg fmbtHeader}${lib.escapeShellArg code}
+  '';
+}
diff --git a/tests/lib/ratpoison.sh b/tests/lib/ratpoison.sh
new file mode 100644
index 000000000000..f196a067a0a0
--- /dev/null
+++ b/tests/lib/ratpoison.sh
@@ -0,0 +1,5 @@
+source @withX@/nix-support/setup-hook
+
+@ratpoison@/bin/ratpoison &
+
+while ! ( @ratpoison@/bin/ratpoison -c windows & sleep 0.5; kill %1; ) | grep .; do :; done
diff --git a/tests/lib/x.sh b/tests/lib/x.sh
new file mode 100644
index 000000000000..d5e3c74a50a7
--- /dev/null
+++ b/tests/lib/x.sh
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
diff --git a/tests/libreoffice.nix b/tests/libreoffice.nix
index bc6f6209746b..9f20d407e2d2 100644
--- a/tests/libreoffice.nix
+++ b/tests/libreoffice.nix
@@ -1,59 +1,12 @@
-{ runCommand, lib
-, xdummy, xorg, ratpoison, fmbt
-, libreoffice
-, dbus, makeFontsConf, dejavu_fonts, carlito
-}:
+{ runCommand, withDBus, withRatpoison, withHome, fmbtRun, libreoffice }:
 let
-  dbusScript = ''
-    mytmp="''${TMPDIR:-/tmp}/temporary-bus-$(id -u)/"
-    mkdir -p "$mytmp"
-    dbusdir="$(mktemp -d -p "$mytmp")"
-    echo "$dbusdir" >&2
-    cat "${dbus}/share/dbus-1/system.conf" | grep -v '[<]user[>]messagebus' > "$dbusdir/system.conf"
-    "${dbus}"/bin/dbus-daemon --nopidfile --nofork --config-file "${dbus}"/share/dbus-1/session.conf --address "unix:path=$dbusdir/session"  >&2 &
-    "${dbus}"/bin/dbus-daemon --nopidfile --nofork --config-file "$dbusdir/system.conf" --address "unix:path=$dbusdir/system" >&2 &
-    export DBUS_SESSION_BUS_ADDRESS="unix:path=$dbusdir/session"
-    export DBUS_SYSTEM_BUS_ADDRESS="unix:path=$dbusdir/system"
-  '';
-  xdummyScript = ''
-    export DISPLAY=":23"
-    xdummy "$DISPLAY" &
-    while ! xprop -root; do
-      sleep 1;
-    done
-
-    xrandr --output default --mode 800x600
-    xrandr --dpi 200
-    echo Xft.dpi:200 | xrdb -
-    xrdb -query
-
-    ratpoison &
-  '';
-  fontconfigScript = ''
-    export FONTCONFIG_FILE="${makeFontsConf {
-      fontDirectories = [ dejavu_fonts carlito ];
-    }}"
-  '';
-  fmbtHeader = ''
-    import os
-    import sys
-    import fmbtx11
-    import time
-
-    screen = fmbtx11.Screen()
-    screen.refreshScreenshot()
-
-  '';
   fmbtScripts = {
     startSpreadsheet = ''
-      if(not screen.verifyOcrText("File",match=1,area=[0.0, 0.0, 0.2, 0.2])):
-        exit(1)
+      assert(screen.verifyOcrText("File",match=1,area=[0.0, 0.0, 0.2, 0.2]))
       screen.tapOcrText("File", area=[0.0, 0.0, 0.2, 0.2])
-      if(not screen.waitOcrText("New",area=[0.0, 0.0, 0.2, 0.2])):
-        exit(2)
+      assert(screen.waitOcrText("New",area=[0.0, 0.0, 0.2, 0.2]))
       screen.tapOcrText("New", area=[0.0, 0.0, 0.2, 0.2])
-      if(not screen.waitOcrText("Spreadsheet",area=[0.0, 0.0, 0.7, 0.2])):
-        exit(3)
+      assert(screen.waitOcrText("Spreadsheet",area=[0.0, 0.0, 0.7, 0.2]))
       screen.tapOcrText("Spreadsheet", area=[0.0, 0.0, 0.7, 0.2])
       time.sleep(1)
       screen.refreshScreenshot()
@@ -61,25 +14,12 @@ let
   };
 in
 runCommand "test-libreoffice" {
-  buildInputs = [
-    xorg.xprop xorg.xrandr xorg.xrdb xdummy ratpoison
-    libreoffice dbus
-    fmbt
-    ];
-  } ''
-  set -x
-  ${xdummyScript}
-  ${dbusScript}
-  ${fontconfigScript}
-
-  export HOME="$PWD"
+  buildInputs = [ withDBus (withRatpoison {}) withHome libreoffice ];
+} ''
   soffice &
+  while ! ratpoison -c "windows %c" | grep -i libreoffice; do sleep 1; done
 
-  while ! ratpoison -c "windows %c" | grep -i libreoffice; do
-    sleep 1
-  done
-
-  fmbt-python -c '${fmbtHeader}${fmbtScripts.startSpreadsheet}'
+  ${fmbtRun fmbtScripts.startSpreadsheet}
   ratpoison -c windows | grep "Calc"
 
   mkdir -p "$out"/share/
diff --git a/tests/maxima.nix b/tests/maxima.nix
index 3203a12f9ffd..cbef7639090d 100644
--- a/tests/maxima.nix
+++ b/tests/maxima.nix
@@ -1,4 +1,4 @@
-{ runCommand, lib
+{ runCommand
 , maxima
 }:
 runCommand "test-maxima" { 
