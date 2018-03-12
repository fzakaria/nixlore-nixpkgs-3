From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] tests: cleanups
Date: Mon, 12 Mar 2018 02:06:11 +0000
Message-ID: <36842.patch.f65ac041b127@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/f65ac041b1278e4f594523f02fce48edb288e6b9
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change layout a bit

Separate tests for PDF generation and tests for PDF viewing; the latter
use the outputs of the former.
---
 tests/coreutils.nix        | 10 ++++++++++
 tests/data/latex-file.tex  | 10 ----------
 tests/default.nix          | 18 +++++++++++++-----
 tests/evince.nix           | 18 ++++++++++++++++++
 tests/imagemagick/pdf.nix  | 13 +++++++++++++
 tests/latex-zathura.nix    | 22 ----------------------
 tests/texlive/pdflatex.nix | 17 +++++++++++++++++
 tests/texlive/pdflatex.tex | 10 ++++++++++
 tests/texlive/xelatex.nix  | 22 ++++++++++++++++++++++
 tests/texlive/xelatex.tex  | 12 ++++++++++++
 tests/zathura.nix          | 19 +++++++++++++++++++
 11 files changed, 134 insertions(+), 37 deletions(-)
 create mode 100644 tests/coreutils.nix
 delete mode 100644 tests/data/latex-file.tex
 create mode 100644 tests/evince.nix
 create mode 100644 tests/imagemagick/pdf.nix
 delete mode 100644 tests/latex-zathura.nix
 create mode 100644 tests/texlive/pdflatex.nix
 create mode 100644 tests/texlive/pdflatex.tex
 create mode 100644 tests/texlive/xelatex.nix
 create mode 100644 tests/texlive/xelatex.tex
 create mode 100644 tests/zathura.nix

diff --git a/tests/coreutils.nix b/tests/coreutils.nix
new file mode 100644
index 000000000000..5f22619ffa5a
--- /dev/null
+++ b/tests/coreutils.nix
@@ -0,0 +1,10 @@
+{ checkAllExecutables, coreutils }:
+{
+  versions = checkAllExecutables coreutils {
+    skipRegexp = "(false|test)";
+    outputRegexp = "(GNU coreutils|Free Software Foundation)";
+  };
+  exit-codes = checkAllExecutables coreutils {
+    outputRegexp = null;
+  };
+}
diff --git a/tests/data/latex-file.tex b/tests/data/latex-file.tex
deleted file mode 100644
index ec9c31400800..000000000000
--- a/tests/data/latex-file.tex
+++ /dev/null
@@ -1,10 +0,0 @@
-\documentclass[a4paper]{article}
-
-\begin{document}
-
-\LARGE
-
-Test LaTeX content
-
-\end{document}
-
diff --git a/tests/default.nix b/tests/default.nix
index 3df6eec194ce..df25c17324bb 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -6,12 +6,20 @@ rec {
 
   maxima = callTest ./maxima.nix {};
   libreoffice = callTest ./libreoffice.nix {};
-  pdf = callTest ./latex-zathura.nix {};
 
-  coreutils-versions = test-lib.checkAllExecutables pkgs.coreutils {
-    skipRegexp = "(false|test)";
+  coreutils = callTest ./coreutils.nix {};
+  coreutils-versions = coreutils.versions;
+  coreutils-exit-codes = coreutils.exit-codes;
+
+  pdflatex = callTest ./texlive/pdflatex.nix {};
+  xelatex = callTest ./texlive/xelatex.nix {};
+
+  imagemagick-pdf = callTest ./imagemagick/pdf.nix {};
+
+  zathura = callTest ./zathura.nix {
+    pdfTest = imagemagick-pdf;
   };
-  coreutils-exit-codes = test-lib.checkAllExecutables pkgs.coreutils {
-    outputRegexp = null;
+  evince = callTest ./evince.nix {
+    pdfTest = imagemagick-pdf;
   };
 }
diff --git a/tests/evince.nix b/tests/evince.nix
new file mode 100644
index 000000000000..ff0512baac60
--- /dev/null
+++ b/tests/evince.nix
@@ -0,0 +1,18 @@
+{ runCommand, withRatpoison, withDBus, withHome, withFonts, fmbtRun, evince, pdfTest }:
+runCommand "test-evince" {
+  buildInputs = [
+    (withRatpoison {}) withDBus withHome (withFonts [])
+    evince
+  ];
+} ''
+  evince "${pdfTest}/text.pdf" &
+  while ! ratpoison -c windows | grep -i text; do sleep 1; done
+  ${fmbtRun ''
+    assert(screen.waitOcrText("${pdfTest.text}",match=1,
+      area=[0.0,0.0,1.0,1.0]))
+  ''}
+
+  mkdir -p "$out"/share/
+  cp -r screenshots "$out/share"
+  exit 0
+''
diff --git a/tests/imagemagick/pdf.nix b/tests/imagemagick/pdf.nix
new file mode 100644
index 000000000000..7dd3c4bee15f
--- /dev/null
+++ b/tests/imagemagick/pdf.nix
@@ -0,0 +1,13 @@
+{ imagemagick, runCommand, text ? "Just a test string", makeFontsConf, lib, tesseract, ghostscript, withFonts }:
+runCommand "imagemagick-pdf-test" {
+  buildInputs = [ imagemagick tesseract (withFonts []) ghostscript];
+  passthru = {
+    inherit text;
+  };
+} ''
+  set -x
+  mkdir -p "$out"
+  convert -font 'DejaVu-Sans' -size 600x -pointsize 32 'caption:  '${lib.escapeShellArg text} "$out/text.pdf"
+  convert "$out/text.pdf" "$out/text-check.png"
+  tesseract -l eng "$out/text-check.png" stdout | grep -F ${lib.escapeShellArg text}
+''
diff --git a/tests/latex-zathura.nix b/tests/latex-zathura.nix
deleted file mode 100644
index a08861003e0a..000000000000
--- a/tests/latex-zathura.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ runCommand, withRatpoison, withDBus, withHome, fmbtRun, zathura, texlive }:
-runCommand "test-latex-zathura" {
-  buildInputs = [
-    (withRatpoison {}) withDBus withHome
-    zathura
-    (texlive.combine { inherit (texlive) scheme-small; })
-  ]; 
-} ''
-  cp "${./data/latex-file.tex}" latex-file.tex
-  pdflatex latex-file.tex
-  zathura ./latex-file.pdf &
-  while ! ratpoison -c windows | grep -i latex-file; do sleep 1; done
-  ${fmbtRun ''
-    screen.type("200=999999k999999h")
-    assert(screen.waitOcrText("Test LaTeX content",match=1,
-      area=[0.0,0.0,1.0,1.0]))
-  ''}
-
-  mkdir -p "$out"/share/
-  cp -r screenshots "$out/share"
-  exit 0
-''
diff --git a/tests/texlive/pdflatex.nix b/tests/texlive/pdflatex.nix
new file mode 100644
index 000000000000..b1b3c0a2e981
--- /dev/null
+++ b/tests/texlive/pdflatex.nix
@@ -0,0 +1,17 @@
+{ substituteAll, texlive, poppler_utils, runCommand, lib, text ? "Just a test string" }:
+runCommand "test-pdflatex" {
+  buildInputs = [
+    (texlive.combine {inherit (texlive) scheme-small; }) poppler_utils
+  ];
+  inherit text;
+  passthru = {
+    inherit text;
+  };
+} ''
+  substituteAll ${./pdflatex.tex} text.tex
+  pdflatex text.tex
+  mkdir -p "$out"
+  cp text.pdf "$out/"
+  pdftotext "$out/text.pdf" "$out/text-check.txt"
+  grep -F ${lib.escapeShellArg text} "$out/text-check.txt"
+''
diff --git a/tests/texlive/pdflatex.tex b/tests/texlive/pdflatex.tex
new file mode 100644
index 000000000000..d8df5ebeaff3
--- /dev/null
+++ b/tests/texlive/pdflatex.tex
@@ -0,0 +1,10 @@
+\documentclass[a4paper]{article}
+
+\begin{document}
+
+\LARGE
+
+@text@
+
+\end{document}
+
diff --git a/tests/texlive/xelatex.nix b/tests/texlive/xelatex.nix
new file mode 100644
index 000000000000..d7d516c29e4d
--- /dev/null
+++ b/tests/texlive/xelatex.nix
@@ -0,0 +1,22 @@
+{ substituteAll, texlive, poppler_utils, imagemagick, tesseract, ghostscript, withFonts, runCommand, lib, text ? "Just a test string" }:
+runCommand "test-xelatex" {
+  buildInputs = [
+    (texlive.combine {inherit (texlive) scheme-small; })
+    (withFonts [])
+    poppler_utils imagemagick tesseract ghostscript
+  ];
+  inherit text;
+  passthru = {
+    inherit text;
+  };
+} ''
+  substituteAll ${./xelatex.tex} text.tex
+  xelatex text.tex
+  mkdir -p "$out"
+  cp text.pdf "$out/"
+  pdftotext "$out/text.pdf" "$out/text-check.txt"
+  grep -F ${lib.escapeShellArg text} "$out/text-check.txt"
+
+  convert -density 300 "$out/text.pdf" "$out/text-check.png"
+  tesseract -l eng "$out/text-check.png" stdout | grep -F ${lib.escapeShellArg text}
+''
diff --git a/tests/texlive/xelatex.tex b/tests/texlive/xelatex.tex
new file mode 100644
index 000000000000..6a546f389275
--- /dev/null
+++ b/tests/texlive/xelatex.tex
@@ -0,0 +1,12 @@
+\documentclass[a4paper]{article}
+\usepackage{fontspec}
+\setmainfont{DejaVu Sans}
+
+\begin{document}
+
+\LARGE
+
+@text@
+
+\end{document}
+
diff --git a/tests/zathura.nix b/tests/zathura.nix
new file mode 100644
index 000000000000..f8e8780e6c04
--- /dev/null
+++ b/tests/zathura.nix
@@ -0,0 +1,19 @@
+{ runCommand, withRatpoison, withDBus, withHome, withFonts, fmbtRun, zathura, pdfTest }:
+runCommand "test-zathura" {
+  buildInputs = [
+    (withRatpoison {}) withDBus withHome (withFonts [])
+    zathura
+  ];
+} ''
+  zathura "${pdfTest}/text.pdf" &
+  while ! ratpoison -c windows | grep -i text; do sleep 1; done
+  ${fmbtRun ''
+    screen.type("200=9999k9999h")
+    assert(screen.waitOcrText("${pdfTest.text}",match=1,
+      area=[0.0,0.0,1.0,1.0]))
+  ''}
+
+  mkdir -p "$out"/share/
+  cp -r screenshots "$out/share"
+  exit 0
+''
