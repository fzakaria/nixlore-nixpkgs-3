From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuplot_full: introduce variant with tikz and lua support (#32941)
Date: Thu, 21 Dec 2017 23:45:35 +0000
Message-ID: <32957.patch.dac9f8b620a9@nixpkgs.nixlore.dev>
In-Reply-To: <32957@nixpkgs.nixlore.dev>
References: <32957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32957/commits/dac9f8b620a9e38c77e63e45f412bc1bd74ed2ab
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/gnuplot/default.nix             | 30 +++++++++++++++++++++++
 pkgs/tools/graphics/gnuplot/default.nix   |  7 ++++++
 pkgs/tools/graphics/gnuplot/setup-hook.sh |  7 ++++++
 pkgs/top-level/all-packages.nix           |  3 +++
 4 files changed, 47 insertions(+)
 create mode 100644 pkgs/test/gnuplot/default.nix
 create mode 100644 pkgs/tools/graphics/gnuplot/setup-hook.sh

diff --git a/pkgs/test/gnuplot/default.nix b/pkgs/test/gnuplot/default.nix
new file mode 100644
index 000000000000..d1b4870fb856
--- /dev/null
+++ b/pkgs/test/gnuplot/default.nix
@@ -0,0 +1,30 @@
+{ runCommand, texlive, gnuplot_full }:
+
+let
+  ## For now, only test the tikz terminal since that requires setup-hook to work
+
+  tex = texlive.combine { inherit (texlive) scheme-small; };
+
+  tikz-plot = runCommand "tikz-plot" { nativeBuildInputs = [ gnuplot_full ]; } ''
+    gnuplot > $out <<EOF
+      set term tikz
+      plot sin(x)
+    EOF
+  '';
+
+  # Ensure gnuplot's tikz files are found and can be successfully used:
+  tikz-pdf = runCommand "tikz-pdf" { nativeBuildInputs = [ tex gnuplot_full ]; } ''
+    cat > doc.tex << EOF
+      \documentclass{article}
+      \usepackage{gnuplot-lua-tikz}
+      \begin{document}
+      \input{${tikz-plot}}
+      \end{document}
+    EOF
+    pdflatex doc.tex
+    pdflatex doc.tex
+
+    mv doc.pdf $out
+  '';
+
+in tikz-pdf
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 8aa14220250f..f90cd1643912 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation rec {
     (if aquaterm then "--with-aquaterm" else "--without-aquaterm")
   ];
 
+  preConfigure = lib.optionalString withTeXLive ''
+    configureFlagsArray+=(--with-texdir=$out/share/texmf-nix/tex/latex/gnuplot)
+  '';
+
   postInstall = lib.optionalString withX ''
     wrapProgram $out/bin/gnuplot \
        --prefix PATH : '${gnused}/bin' \
@@ -58,6 +62,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Set TEXINPUTS to include us
+  setupHook = lib.optionalString (withTeXLive) ./setup-hook.sh;
+
   meta = with lib; {
     homepage = http://www.gnuplot.info/;
     description = "A portable command-line driven graphing utility for many platforms";
diff --git a/pkgs/tools/graphics/gnuplot/setup-hook.sh b/pkgs/tools/graphics/gnuplot/setup-hook.sh
new file mode 100644
index 000000000000..9c5424e881e3
--- /dev/null
+++ b/pkgs/tools/graphics/gnuplot/setup-hook.sh
@@ -0,0 +1,7 @@
+addTeXMFPath () {
+    if test -d "$1/share/texmf-nix"; then
+        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
+    fi
+}
+
+envHooks+=(addTeXMFPath)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30b7b594cce0..4a94a3c1864d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2375,6 +2375,7 @@ with pkgs;
   gnuplot = libsForQt5.callPackage ../tools/graphics/gnuplot { };
 
   gnuplot_qt = gnuplot.override { withQt = true; };
+  gnuplot_full = gnuplot.override { withTeXLive = true; withLua = true; withQt = true; };
 
   # must have AquaTerm installed separately
   gnuplot_aquaterm = gnuplot.override { aquaterm = true; };
@@ -20105,6 +20106,8 @@ with pkgs;
     cc-multilib-clang = callPackage ../test/cc-wrapper/multilib.nix { stdenv = clangMultiStdenv; };
 
     macOSSierraShared = callPackage ../test/macos-sierra-shared {};
+
+    gnuplot = callPackage ../test/gnuplot { };
   };
 
   duti = callPackage ../os-specific/darwin/duti {};
