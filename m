From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] add emacs-packages
Date: Fri, 17 Apr 2015 17:39:03 +0000
Message-ID: <7431.patch.6bd7223c9869@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/6bd7223c98694c9658bc255f77c2495efa94d0b1
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expressions are generated from the metadata in
pkgs/top-level/emacs-packages.json. The packages from emacsPackages
which have metadata have been dropped. The remaining packages from
emacsPackages have been moved over to emacs-packages, and ported to
melpaBuild where that was easy to do.
---
 .../emacs-modes/auto-complete/default.nix     |   30 -
 .../editors/emacs-modes/calfw/default.nix     |   34 -
 .../color-theme-solarized/default.nix         |   32 -
 .../emacs-modes/color-theme/default.nix       |   26 -
 .../emacs-modes/color-theme/fix-build.patch   |   19 -
 .../emacs-modes/color-theme/gnus-bug.diff     |   28 -
 .../editors/emacs-modes/dash/default.nix      |   23 -
 .../editors/emacs-modes/ecb/default.nix       |   48 -
 .../editors/emacs-modes/ensime/default.nix    |   22 -
 .../editors/emacs-modes/ess/default.nix       |   21 -
 .../editors/emacs-modes/flycheck/default.nix  |   32 -
 .../emacs-modes/flymake-cursor/default.nix    |   30 -
 .../editors/emacs-modes/gh/default.nix        |   31 -
 .../editors/emacs-modes/gist/default.nix      |   36 -
 .../editors/emacs-modes/git-modes/default.nix |   29 -
 .../emacs-modes/graphviz-dot/default.nix      |   25 -
 .../editors/emacs-modes/haskell/default.nix   |   32 -
 .../editors/emacs-modes/haskell/git.nix       |   39 -
 .../editors/emacs-modes/hsc3/default.nix      |   27 -
 .../editors/emacs-modes/htmlize/builder.sh    |    4 -
 .../editors/emacs-modes/htmlize/default.nix   |   16 -
 .../editors/emacs-modes/idris/default.nix     |   31 -
 .../editors/emacs-modes/jabber/default.nix    |   23 -
 .../editors/emacs-modes/jade/default.nix      |   30 -
 .../editors/emacs-modes/js2/default.nix       |   22 -
 .../editors/emacs-modes/let-alist/default.nix |   27 -
 .../editors/emacs-modes/logito/default.nix    |   30 -
 .../emacs-modes/lorem-ipsum/default.nix       |   32 -
 .../editors/emacs-modes/magit/default.nix     |   51 -
 .../emacs-modes/metaweblog/default.nix        |   31 -
 .../emacs-modes/offlineimap/default.nix       |   28 -
 .../editors/emacs-modes/org/default.nix       |   50 -
 .../editors/emacs-modes/org2blog/default.nix  |   34 -
 .../editors/emacs-modes/pcache/default.nix    |   30 -
 .../editors/emacs-modes/php/builder.sh        |    7 -
 .../editors/emacs-modes/php/default.nix       |   12 -
 .../editors/emacs-modes/quack/default.nix     |   32 -
 .../rainbow-delimiters/default.nix            |   23 -
 .../editors/emacs-modes/rect-mark/default.nix |   32 -
 .../editors/emacs-modes/rudel/default.nix     |   28 -
 .../editors/emacs-modes/s/default.nix         |   23 -
 .../editors/emacs-modes/sbt-mode/default.nix  |   24 -
 .../editors/emacs-modes/scala-mode/v1.nix     |   30 -
 .../editors/emacs-modes/scala-mode/v2.nix     |   24 -
 .../structured-haskell-mode/default.nix       |   23 -
 .../emacs-modes/sunrise-commander/default.nix |   30 -
 .../editors/emacs-modes/tuareg/default.nix    |   28 -
 .../editors/emacs-modes/writegood/default.nix |   30 -
 .../editors/emacs-modes/xml-rpc/default.nix   |   32 -
 pkgs/top-level/all-packages.nix               |  180 +-
 pkgs/top-level/emacs-packages.nix             | 1523 ++++-------------
 51 files changed, 336 insertions(+), 2748 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs-modes/auto-complete/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/calfw/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch
 delete mode 100644 pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff
 delete mode 100644 pkgs/applications/editors/emacs-modes/dash/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/ecb/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/ensime/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/ess/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/flycheck/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/gh/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/gist/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/git-modes/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/haskell/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/haskell/git.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/hsc3/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/htmlize/builder.sh
 delete mode 100644 pkgs/applications/editors/emacs-modes/htmlize/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/idris/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/jabber/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/jade/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/js2/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/let-alist/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/logito/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/magit/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/metaweblog/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/offlineimap/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/org/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/org2blog/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/pcache/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/php/builder.sh
 delete mode 100644 pkgs/applications/editors/emacs-modes/php/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/quack/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/rect-mark/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/rudel/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/s/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/sbt-mode/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/scala-mode/v1.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/scala-mode/v2.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/tuareg/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/writegood/default.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/xml-rpc/default.nix

diff --git a/pkgs/applications/editors/emacs-modes/auto-complete/default.nix b/pkgs/applications/editors/emacs-modes/auto-complete/default.nix
deleted file mode 100644
index 40f172316efc..000000000000
--- a/pkgs/applications/editors/emacs-modes/auto-complete/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "auto-complete-1.3.1";
-
-  src = fetchurl {
-    url = "http://cx4a.org/pub/auto-complete/${name}.tar.bz2";
-    sha256 = "124qxfp0pcphwlmrasbfrci48brxnrzc38h4wcf2sn20x1mvcrlj";
-  };
-
-  buildInputs = [ emacs ];
-
-  preInstall = ''
-    install -d $out/share/emacs/site-lisp
-  '';
-
-  installFlags = "DIR=$(out)/share/emacs/site-lisp";
-
-  postInstall = ''
-    ln -s javascript-mode $out/share/emacs/site-lisp/ac-dict/js2-mode
-  '';
-
-  meta = {
-    description = "Auto-complete extension for Emacs";
-    homepage = http://cx4a.org/software/auto-complete/;
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/calfw/default.nix b/pkgs/applications/editors/emacs-modes/calfw/default.nix
deleted file mode 100644
index c173684fab4c..000000000000
--- a/pkgs/applications/editors/emacs-modes/calfw/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ fetchgit, stdenv, emacs }:
-
-# TODO: byte-compile in build phase - a buildEmacsPackage that does
-# that would be nice
-
-stdenv.mkDerivation rec {
-  name = "calfw-1.3-5-ga9b6615";
-
-  src = fetchgit {
-    url = "git://github.com/kiwanami/emacs-calfw.git";
-    rev = "a9b6615b6666bbebe78257c557fd9a2e3a325d8d";
-    sha256 = "524acc8fec7e64ebe0d370ddb1d96eee6a409d650b79011fa910c35225a7f393";
-  };
-
-  buildInputs = [ emacs ];
-
-  installPhase =
-    ''
-       mkdir -p "$out/share/doc/${name}"
-       cp -v readme.md "$out/share/doc/${name}"
-
-       mkdir -p "$out/share/emacs/site-lisp/"
-       cp *.el "$out/share/emacs/site-lisp/"
-    '';
-
-  meta = {
-    description = "A calendar framework for Emacs";
-
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    maintainers = with stdenv.lib.maintainers; [ chaoflow ];
-    platforms = stdenv.lib.platforms.gnu;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix
deleted file mode 100644
index 35f9bd3ceb2a..000000000000
--- a/pkgs/applications/editors/emacs-modes/color-theme-solarized/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{stdenv, fetchgit, emacs, colorTheme}:
-
-stdenv.mkDerivation rec {
-  name = "color-theme-6.5.5";
-
-  src = fetchgit {
-    url = https://github.com/sellout/emacs-color-theme-solarized.git;
-    rev = "6a2c7ca0181585858e6e8054cb99db837e2ef72f";
-    sha256 = "3c46a3d66c75ec4456209eeafdb03282148b289b12e8474f6a8962f3894796e8";
-  };
-
-  buildInputs = [ emacs ];
-  propagatedUserEnvPkgs = [ colorTheme ];
-
-
-  buildPhase = ''
-    emacs -L . -L ${colorTheme}/share/emacs/site-lisp --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    install *.el* $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Precision colors for machines and people";
-    homepage = http://ethanschoonover.com/solarized;
-    license = stdenv.lib.licenses.mit;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/color-theme/default.nix b/pkgs/applications/editors/emacs-modes/color-theme/default.nix
deleted file mode 100644
index a3d76a307c74..000000000000
--- a/pkgs/applications/editors/emacs-modes/color-theme/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-stdenv.mkDerivation rec {
-  name = "color-theme-6.6.0";
-
-  src = fetchurl {
-    url = "mirror://savannah/color-theme/${name}.tar.gz";
-    sha256 = "0yx1ghcjc66s1rl0v3d4r1k88ifw591hf814ly3d73acvh15zlsn";
-  };
-
-  # patches from http://aur.archlinux.org/packages.php?ID=54883
-  patches = [ ./fix-build.patch ./gnus-bug.diff ];
-
-  buildInputs = [ emacs ];
-
-  installFlags = [ "ELISPDIR=$(out)/share/emacs/site-lisp" ];
-  installTargets = "install-bin";
-
-  meta = {
-    description = "Emacs-lisp mode for skinning your Emacs";
-    homepage = http://www.nongnu.org/color-theme;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch b/pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch
deleted file mode 100644
index cfc237c8cdc1..000000000000
--- a/pkgs/applications/editors/emacs-modes/color-theme/fix-build.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/Makefile	2009-05-15 18:22:49.000000000 +0200
-+++ b/Makefile	2009-05-16 08:59:36.000000000 +0200
-@@ -15,6 +15,7 @@
- TARGET	= $(patsubst %.el,%.elc,$(SPECIAL) $(SOURCE))
- MANUAL  = color-theme
- MISC	= AUTHORS COPYING ChangeLog Makefile.defs Makefile $(AUTOLOADFILE).in
-+LOADPATH = "$(shell pwd)" "$(shell pwd)/themes"
- #AUTHORS CREDITS HISTORY NEWS README Makefile ChangeLog \
- #ChangeLog.2005 ChangeLog.2004 ChangeLog.2003 ChangeLog.2002 \
- #ChangeLog.2001 servers.pl color-theme-auto.in color-theme.texi
-@@ -47,7 +48,7 @@
- 
- %.elc: %.el
- 	@$(EMACS) $(OPTIONCOMPILE) \
--	--eval '(setq load-path (cons "." load-path))' \
-+	--eval '(setq load-path (append load-path (list $(LOADPATH))))' \
- 	-f batch-byte-compile $<
- 
- %.info: %.texi
diff --git a/pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff b/pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff
deleted file mode 100644
index 9d227df562e1..000000000000
--- a/pkgs/applications/editors/emacs-modes/color-theme/gnus-bug.diff
+++ /dev/null
@@ -1,28 +0,0 @@
-diff -Naur color-theme-6.6.0.orig/color-theme.el color-theme-6.6.0.new/color-theme.el
---- color-theme-6.6.0.orig/color-theme.el	2011-11-18 01:17:29.000000000 +0100
-+++ color-theme-6.6.0.new/color-theme.el	2011-11-18 01:24:07.000000000 +0100
-@@ -73,9 +73,10 @@
-   "Non-nil if running XEmacs.")
- 
- ;; Add this since it appears to miss in emacs-2x
--(or (fboundp 'replace-in-string)
--    (defun replace-in-string (target old new)
--      (replace-regexp-in-string old new  target)))
-+(if (fboundp 'replace-in-string)
-+    (defalias 'color-theme-replace-in-string 'replace-in-string)
-+  (defsubst color-theme-replace-in-string (target old new &optional literal)
-+    (replace-regexp-in-string old new target nil literal)))
- 
- ;; face-attr-construct has a problem in Emacs 20.7 and older when
- ;; dealing with inverse-video faces.  Here is a short test to check
-@@ -1626,8 +1627,8 @@
-        (add-to-list 'color-themes
-                     (list ',n
-                           (upcase-initials
--                           (replace-in-string
--                            (replace-in-string 
-+                           (color-theme-replace-in-string
-+                            (color-theme-replace-in-string 
-                              (symbol-name ',n) "^color-theme-" "") "-" " "))
-                           ,author))
-        (defun ,n ()
diff --git a/pkgs/applications/editors/emacs-modes/dash/default.nix b/pkgs/applications/editors/emacs-modes/dash/default.nix
deleted file mode 100644
index aacc33c9b516..000000000000
--- a/pkgs/applications/editors/emacs-modes/dash/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-let version = "1.5.0";
-
-in stdenv.mkDerivation {
-  name = "emacs-dash-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/magnars/dash.el/archive/${version}.tar.gz";
-    sha256 = "0c6jknzy306vn22vqlabxkwxfnllrd33spymi74fkirbxaxvp8kp";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-}
diff --git a/pkgs/applications/editors/emacs-modes/ecb/default.nix b/pkgs/applications/editors/emacs-modes/ecb/default.nix
deleted file mode 100644
index 807bb91f850c..000000000000
--- a/pkgs/applications/editors/emacs-modes/ecb/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ fetchurl, stdenv, emacs, cedet, jdee, texinfo }:
-
-stdenv.mkDerivation rec {
-  name = "ecb-2.40";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/ecb/${name}.tar.gz";
-    sha256 = "0gp56ixfgnyk2j1fps4mk1yv1vpz81kivb3gq9f56jw4kdlhjrjs";
-  };
-
-  buildInputs = [ emacs ];
-  propagatedBuildInputs = [ cedet jdee ];
-  propagatedUserEnvPkgs = propagatedBuildInputs;
-
-  patchPhase = ''
-    sed -i "Makefile" \
-        -e 's|CEDET[[:blank:]]*=.*$|CEDET = ${cedet}/share/emacs/site-lisp|g ;
-            s|INSTALLINFO[[:blank:]]*=.*$|INSTALLINFO = ${texinfo}/bin/install-info|g ;
-            s|MAKEINFO[[:blank:]]*=.*$|MAKEINFO = ${texinfo}/bin/makeinfo|g ;
-            s|common/cedet.el|cedet.el|g'
-  '';
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp -rv *.el *.elc ecb-images "$out/share/emacs/site-lisp"
-
-    mkdir -p "$out/share/info"
-    cp -v info-help/*.info* "$out/share/info"
-  '';
-
-  meta = {
-    description = "ECB, the Emacs Code browser";
-
-    longDescription = ''
-      ECB stands for "Emacs Code Browser".  While Emacs already has
-      good editing support for many modes, its browsing support is
-      somewhat lacking.  That's where ECB comes in: it displays a
-      number of informational windows that allow for easy source code
-      navigation and overview.
-    '';
-
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    homepage = http://ecb.sourceforge.net/;
-
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/ensime/default.nix b/pkgs/applications/editors/emacs-modes/ensime/default.nix
deleted file mode 100644
index d776103a6627..000000000000
--- a/pkgs/applications/editors/emacs-modes/ensime/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, fetchurl, emacs, unzip, autoComplete, dash, s, scalaMode2, sbtMode }:
-
-stdenv.mkDerivation {
-  name = "emacs-ensime-2014-09-04";
-
-  src = fetchurl {
-    url = "https://github.com/ensime/ensime-emacs/archive/d3820a3f362975f6e14b817988ec07bfef2b4dad.zip";
-    sha256 = "0gwr0r92z2hh2x8g0hpxaar2vvfk1b91cp6v04gaasw0fvl5i7g5";
-  };
-
-  buildInputs = [ emacs unzip ];
-  propagatedUserEnvPkgs = [ autoComplete dash s scalaMode2 sbtMode ];
-
-  buildPhase = ''
-    emacs -L . -L ${autoComplete}/share/emacs/site-lisp --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-}
diff --git a/pkgs/applications/editors/emacs-modes/ess/default.nix b/pkgs/applications/editors/emacs-modes/ess/default.nix
deleted file mode 100644
index a2c73907115c..000000000000
--- a/pkgs/applications/editors/emacs-modes/ess/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, fetchurl, emacs, texinfo }:
-
-stdenv.mkDerivation rec {
-  name = "ess-14.09";
-
-  src = fetchurl {
-    url = "http://ess.r-project.org/downloads/ess/${name}.tgz";
-    sha256 = "0wa507jfmq3k7x0vigd2yzb4j2190ix4wnnpv7ql4bjy0vfvmwdn";
-  };
-
-  buildInputs = [ emacs texinfo ];
-
-  configurePhase = "makeFlags=PREFIX=$out";
-
-  meta = {
-    description = "Emacs Speaks Statistics";
-    homepage = "http://ess.r-project.org/";
-    license = stdenv.lib.licenses.gpl2Plus;
-    hydraPlatforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/flycheck/default.nix b/pkgs/applications/editors/emacs-modes/flycheck/default.nix
deleted file mode 100644
index 98eab4d477c7..000000000000
--- a/pkgs/applications/editors/emacs-modes/flycheck/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchFromGitHub, emacs, let-alist, dash, texinfo }:
-
-stdenv.mkDerivation {
-  name = "flycheck-0.22-64-g90dbc2d";
-
-  src = fetchFromGitHub {
-    owner = "flycheck";
-    repo = "flycheck";
-    rev = "90dbc2d";
-    sha256 = "08bg4jps6hjldbcrvqarrwdv4xzirm5pns5s0331wm0sc47yvbli";
-  };
-
-  buildInputs = [ emacs texinfo ];
-
-  buildPhase = ''
-    emacs -L ${let-alist}/share/emacs/site-lisp -L ${dash}/share/emacs/site-lisp --batch -f batch-byte-compile flycheck.el
-    makeinfo --force --no-split -o doc/flycheck.info doc/flycheck.texi
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp $out/share/info
-    mv flycheck.el flycheck.elc $out/share/emacs/site-lisp/
-    mv "doc/"*.info $out/share/info/
-  '';
-
-  meta = {
-    homepage = "https://github.com/magit/git-modes";
-    description = "Emacs modes for various Git-related files";
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ simons ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix b/pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix
deleted file mode 100644
index eae338d241de..000000000000
--- a/pkgs/applications/editors/emacs-modes/flymake-cursor/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "flymake-cursor-0.1.5";
-
-  src = fetchurl {
-    url = "http://www.emacswiki.org/emacs/download/flymake-cursor.el";
-    sha256 = "10cpzrd588ya52blghxss5zkn6x8hc7bx1h0qbcdlybbmkjgpkxr";
-  };
-
-  phases = [ "buildPhase" "installPhase"];
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    cp $src flymake-cursor.el
-    emacs --batch -f batch-byte-compile flymake-cursor.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install flymake-cursor.el flymake-cursor.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Displays flymake error msg in minibuffer after delay";
-    homepage = http://www.emacswiki.org/emacs/flymake-cursor.el;
-    license = stdenv.lib.licenses.publicDomain;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/gh/default.nix b/pkgs/applications/editors/emacs-modes/gh/default.nix
deleted file mode 100644
index dca84a7936d7..000000000000
--- a/pkgs/applications/editors/emacs-modes/gh/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchgit, emacs, pcache, logito }:
-
-stdenv.mkDerivation rec {
-  name = "gh-0.5.3";
-
-  src = fetchgit {
-    url = "https://github.com/sigma/gh.el.git";
-    rev = "ef03b63d063ec22f03af449aa955c98dfad7f80e";
-    sha256 = "efa231e0091e8c7785385149dc97b2d8dc24aba65f4b0974b8ed7f62b7596ad3";
-  };
-
-  buildInputs = [ emacs ];
-  propagatedUserEnvPkgs = [ pcache logito ];
-
-  patchPhase = ''
-    sed -i Makefile \
-      -e "s|^ *EFLAGS *=|& -L ${pcache}/share/emacs/site-lisp -L ${logito}/share/emacs/site-lisp --eval '(setq user-emacs-directory \"./\")'|" \
-      -e "s|/usr/local|$out|" \
-      -e "s|/site-lisp/\$(PKGNAME)|/site-lisp|"
-  '';
-
-  buildPhase = "make lisp";
-
-  meta = {
-    description = "A (very early) GitHub client library for Emacs";
-    homepage = https://github.com/sigma/gh.el;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/gist/default.nix b/pkgs/applications/editors/emacs-modes/gist/default.nix
deleted file mode 100644
index 08471247f081..000000000000
--- a/pkgs/applications/editors/emacs-modes/gist/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchgit, emacs, gh, pcache, logito }:
-
-stdenv.mkDerivation rec {
-  name = "gist-1.0";
-
-  src = fetchgit {
-    url = "https://github.com/sigma/gist.el.git";
-    rev = "bbb457e4eaaf5f96cfaaa4f63021e3e542bfbfed";
-    sha256 = "469f9df52076d0c6038183cff4b9415bca98de66c08814a60b69729b44bdf294";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L ${gh}/share/emacs/site-lisp \
-          -L ${pcache}/share/emacs/site-lisp \
-          -L ${logito}/share/emacs/site-lisp \
-          --eval '(setq user-emacs-directory "./")' \
-          --batch -f batch-byte-compile gist.el
-  '';
-
-  propagatedUserEnvPkgs = [ gh pcache logito ];
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install gist.el gist.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Emacs integration for gist.github.com";
-    homepage = https://github.com/sigma/gist.el;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/git-modes/default.nix b/pkgs/applications/editors/emacs-modes/git-modes/default.nix
deleted file mode 100644
index 8a2ca6eb9090..000000000000
--- a/pkgs/applications/editors/emacs-modes/git-modes/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, emacs }:
-
-let
-  version = "0.15.0-8-g4e10851";
-in
-stdenv.mkDerivation {
-  name = "git-modes-${version}";
-
-  src = fetchFromGitHub {
-    owner = "magit";
-    repo = "git-modes";
-    rev = "4e10851843145e0c05fc665683d3b487a57ad114";
-    sha256 = "13j794a2p4ql9dnw2z0c1m0ybclxsicbk8cmmfqcchs4ygiyc6ag";
-  };
-
-  buildInputs = [ emacs ];
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    mv *.el *.elc $out/share/emacs/site-lisp/
-  '';
-
-  meta = {
-    homepage = "https://github.com/magit/git-modes";
-    description = "Emacs modes for various Git-related files";
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ simons ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix b/pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix
deleted file mode 100644
index c1291126a1e9..000000000000
--- a/pkgs/applications/editors/emacs-modes/graphviz-dot/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "graphviz-dot-mode-0.3.3";
-
-  src = fetchurl {
-    url = "http://www.graphviz.org/Misc/graphviz-dot-mode.el";
-    sha256 = "6465c18cfaa519a063cf664207613f70b0a17ac5eabcfaa949b3c4c289842953";
-  };
-
-  buildInputs = [ emacs ];
-
-  unpackPhase = ":";
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp -v ${src} "$out/share/emacs/site-lisp/graphviz-dot-mode.el"
-    emacs -batch --eval '(setq load-path (cons "." load-path))' -f batch-byte-compile "$out/share/emacs/site-lisp/graphviz-dot-mode.el"
-  '';
-
-  meta = {
-    homepage = "http://www.graphviz.org/";
-    description = "An emacs mode for the DOT Language, used by graphviz";
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/haskell/default.nix b/pkgs/applications/editors/emacs-modes/haskell/default.nix
deleted file mode 100644
index 7f4373c41ba6..000000000000
--- a/pkgs/applications/editors/emacs-modes/haskell/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchurl, emacs, texinfo }:
-
-let
-  version = "13.10";
-in
-stdenv.mkDerivation {
-  name = "haskell-mode-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/haskell/haskell-mode/archive/v${version}.tar.gz";
-    sha256 = "0hcg7wpalcdw8j36m8vd854zrrgym074r7m903rpwfrhx9mlg02b";
-  };
-
-  buildInputs = [ emacs texinfo ];
-
-  makeFlags = "VERSION=${version} GIT_VERSION=${version}";
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    cp *.el *.elc *.hs $out/share/emacs/site-lisp/
-    mkdir -p $out/share/info
-    cp -v *.info* $out/share/info/
-  '';
-
-  meta = {
-    homepage = "http://github.com/haskell/haskell-mode";
-    description = "Haskell mode for Emacs";
-
-    platforms = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.simons ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/haskell/git.nix b/pkgs/applications/editors/emacs-modes/haskell/git.nix
deleted file mode 100644
index 20de1cae4d3a..000000000000
--- a/pkgs/applications/editors/emacs-modes/haskell/git.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchFromGitHub, emacs, texinfo }:
-
-let
-  version = "13.10-361-gfa09425";      # git describe --tags
-in
-stdenv.mkDerivation {
-  name = "haskell-mode-${version}";
-
-  src = fetchFromGitHub {
-    owner = "haskell";
-    repo = "haskell-mode";
-    rev = "v${version}";
-    sha256 = "1bq4gddzwjy2w1hbsmwxcamcy87amz7ksy1vmpwg0qij88fk4av9";
-  };
-
-  buildInputs = [ emacs texinfo ];
-
-  makeFlags = "VERSION=v${version} GIT_VERSION=v${version}";
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    cp *.el *.elc *.hs $out/share/emacs/site-lisp/
-    mkdir -p $out/share/info
-    cp -v *.info* $out/share/info/
-  '';
-
-  # The test suite must run *after* copying the generated files to $out
-  # because "make check" implies "make clean".
-  doInstallCheck = true;
-  installCheckTarget = "check";
-
-  meta = {
-    homepage = "http://github.com/haskell/haskell-mode";
-    description = "Haskell mode for Emacs";
-
-    platforms = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.simons ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/hsc3/default.nix b/pkgs/applications/editors/emacs-modes/hsc3/default.nix
deleted file mode 100644
index 150bd3593fdb..000000000000
--- a/pkgs/applications/editors/emacs-modes/hsc3/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-# this package installs the emacs-mode which
-# resides in the hsc3 sources.
-
-let version = "0.15";
-
-in stdenv.mkDerivation {
-  name = "hsc3-mode-${version}";
-  src = fetchurl {
-    url = http://hackage.haskell.org/package/hsc3-0.15/hsc3-0.15.tar.gz;
-    sha256 = "2f3b15655419cf8ebe25ab1c6ec22993b2589b4ffca7c3a75ce478ca78a0bde6";
-  }; 
-
-  buildInputs = [ emacs ];
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp "emacs/hsc3.el" "$out/share/emacs/site-lisp"
-  '';
-
-  meta = {
-    homepage = http://rd.slavepianos.org/?t=hsc3;
-    description = "hsc3 mode package for Emacs";
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/htmlize/builder.sh b/pkgs/applications/editors/emacs-modes/htmlize/builder.sh
deleted file mode 100644
index ccbd9d8e8a7e..000000000000
--- a/pkgs/applications/editors/emacs-modes/htmlize/builder.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/share/emacs/site-lisp
-cp $src $out/share/emacs/site-lisp/htmlize.el
diff --git a/pkgs/applications/editors/emacs-modes/htmlize/default.nix b/pkgs/applications/editors/emacs-modes/htmlize/default.nix
deleted file mode 100644
index 96cc4e040c4f..000000000000
--- a/pkgs/applications/editors/emacs-modes/htmlize/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation {
-  name = "htmlize-1.47";
-
-  builder = ./builder.sh;
-
-  src = fetchurl {
-    url = http://fly.srk.fer.hr/~hniksic/emacs/htmlize.el.cgi;
-    sha256 = "0m7lby95w9sj0xlqv39imlbp80x8ajd295cs6079jyhmryf6mr10";
-  };
-
-  meta = {
-    description = "Convert buffer text and decorations to HTML";
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/idris/default.nix b/pkgs/applications/editors/emacs-modes/idris/default.nix
deleted file mode 100644
index a631939b55c7..000000000000
--- a/pkgs/applications/editors/emacs-modes/idris/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  pname = "idris-mode";
-  version = "0.9.15";
-
-  src = fetchurl {
-    url = "https://github.com/idris-hackers/${pname}/archive/${version}.tar.gz";
-    sha256 = "0ag7qqsv64rifk9ncdxv4gyylfbw6c8y2wq610l4pabqv2qrlh9r";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Emacs major mode for Idris";
-    homepage = https://github.com/idris-hackers/idris-mode;
-    license = stdenv.lib.licenses.gpl3;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/jabber/default.nix b/pkgs/applications/editors/emacs-modes/jabber/default.nix
deleted file mode 100644
index 82028722f54c..000000000000
--- a/pkgs/applications/editors/emacs-modes/jabber/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-stdenv.mkDerivation rec {
-  pname  = "emacs-jabber";
-  version = "0.8.0";
-  name = "${pname}-${version}";
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${name}.tar.bz2";
-    sha256 = "75e3b7853de4783b8ab8270dcbe6a1e4f576224f77f7463116532e11c6498c26";
-  };
-  buildInputs = [ emacs ];
-  meta = {
-    description = "A Jabber client for Emacs";
-    longDescription = ''
-      jabber.el is a Jabber client for Emacs. It may seem strange to have a
-      chat client in an editor, but consider that chatting is, after all, just
-      a special case of text editing.
-    '';
-    homepage = http://emacs-jabber.sourceforge.net/;
-    license = [ "GPLv2+" ];
-    maintainers = with stdenv.lib.maintainers; [ astsmtl ];
-    platforms = with stdenv.lib.platforms; linux;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/jade/default.nix b/pkgs/applications/editors/emacs-modes/jade/default.nix
deleted file mode 100644
index 925fa54c735f..000000000000
--- a/pkgs/applications/editors/emacs-modes/jade/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchgit, emacs }:
-
-stdenv.mkDerivation {
-  name = "jade-mode-0-20120802";
-
-  src = fetchgit {
-    url = "https://github.com/brianc/jade-mode.git";
-    rev = "275ab149edb0f6bcfae6ac17ba456f3351191604";
-    sha256 = "3cd2bebcd66e59d60b8e5e538e65a8ffdfc9a53b86443090a284e8329d7cb09b";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs --batch -L . -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    cp *.el *.elc $out/share/emacs/site-lisp/
-  '';
-
-  meta = {
-    description = "Emacs major mode for jade and stylus";
-    homepage = https://github.com/brianc/jade-mode;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/js2/default.nix b/pkgs/applications/editors/emacs-modes/js2/default.nix
deleted file mode 100644
index ba9fb4f8d6f8..000000000000
--- a/pkgs/applications/editors/emacs-modes/js2/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, fetchgit, emacs }:
-
-stdenv.mkDerivation {
-  name = "js2-mode-0-20141118";
-
-  src = fetchgit {
-    url = "git://github.com/mooz/js2-mode.git";
-    rev = "3abcd90ddc2f446ddf0fb874dd79ba870c26ad2d";
-    sha256 = "c0aaab4eeb8d60cfd5c382c3e30d4725e5ec492720d573e663ea69ee43aa73a8";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs --batch -f batch-byte-compile js2-mode.el
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    cp js2-mode.el js2-mode.elc $out/share/emacs/site-lisp/
-  '';
-}
diff --git a/pkgs/applications/editors/emacs-modes/let-alist/default.nix b/pkgs/applications/editors/emacs-modes/let-alist/default.nix
deleted file mode 100644
index 863e9f95d95e..000000000000
--- a/pkgs/applications/editors/emacs-modes/let-alist/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "let-alist-1.0.3";
-
-  src = fetchurl {
-    url = "http://elpa.gnu.org/packages/let-alist-1.0.3.el";
-    sha256 = "12n1cmjc7hzyy0jmsdxqz1hqzg4ri4nvvi0p9mw1d6v44xzfm0mx";
-  };
-
-  buildInputs = [ emacs ];
-
-  unpackPhase = "cp -v ${src} let-alist.el";
-  buildPhase = "emacs --batch -f batch-byte-compile let-alist.el";
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    mv -v *.el *.elc $out/share/emacs/site-lisp/
-  '';
-
-  meta = {
-    homepage = "http://elpa.gnu.org/packages/let-alist.html";
-    description = "Easily let-bind values of an assoc-list by their names";
-    license = stdenv.lib.licenses.gpl3Plus;
-    maintainers = with stdenv.lib.maintainers; [ simons ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/logito/default.nix b/pkgs/applications/editors/emacs-modes/logito/default.nix
deleted file mode 100644
index a47f04472ec7..000000000000
--- a/pkgs/applications/editors/emacs-modes/logito/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchgit, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "logito-0.1";
-
-  src = fetchgit {
-    url = "https://github.com/sigma/logito.git";
-    rev = "824acb89d2cc18cb47281a4fbddd81ad244a2052";
-    sha256 = "b9a7433417eafc5bc158f63dddf559b2044368eb3061f0264169de319c68fe4a";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs --batch -f batch-byte-compile logito.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install logito.el logito.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "tiny logging framework for Emacs";
-    homepage = https://github.com/sigma/logito;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix b/pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix
deleted file mode 100644
index b75c51d3bd74..000000000000
--- a/pkgs/applications/editors/emacs-modes/lorem-ipsum/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchurl, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "lorem-ipsum-0.1";
-
-  src = fetchurl {
-    url = "http://www.emacswiki.org/emacs/download/lorem-ipsum.el";
-    sha256 = "122d0z3xqfaikgk34l7bh989mfxddin2ljinysp2lqw8djfi7jsl";
-  };
-
-  phases = [ "buildPhase" "installPhase"];
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    cp $src lorem-ipsum.el
-    emacs --batch -f batch-byte-compile lorem-ipsum.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install lorem-ipsum.el lorem-ipsum.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Insert dummy pseudo Latin text for Emacs";
-    homepage = http://www.emacswiki.org/emacs/LoremIpsum;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/magit/default.nix b/pkgs/applications/editors/emacs-modes/magit/default.nix
deleted file mode 100644
index 676a86985f8f..000000000000
--- a/pkgs/applications/editors/emacs-modes/magit/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ stdenv, fetchFromGitHub, emacs, texinfo, gitModes, git }:
-
-stdenv.mkDerivation rec {
-  name = "magit-90141025";
-
-  src = fetchFromGitHub {
-    owner = "magit";
-    repo = "magit";
-    rev = "50c08522c8a3c67e0f3b821fe4df61e8bd456ff9";
-    sha256 = "0mzyx72pidzvla1x2qszn3c60n2j0n8i5k875c4difvd1n4p0vsk";
-  };
-
-  buildInputs = [ emacs texinfo git ];
-  propagatedUserEnvPkgs = [ gitModes ];
-
-  configurePhase = ''
-    makeFlagsArray=(
-      PREFIX="$out"
-      EFLAGS="-L ${gitModes}/share/emacs/site-lisp"
-      lispdir="$out/share/emacs/site-lisp"
-    )
-  '';
-
-  doCheck = true;
-  checkTarget = "test";
-
-  postInstall = ''
-    mkdir -p $out/bin
-    mv "bin/"* $out/bin/
-  '';
-
-  meta = {
-    homepage = "https://github.com/magit/magit";
-    description = "Magit, an Emacs interface to Git";
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    longDescription = ''
-      With Magit, you can inspect and modify your Git repositories with
-      Emacs. You can review and commit the changes you have made to the
-      tracked files, for example, and you can browse the history of past
-      changes. There is support for cherry picking, reverting, merging,
-      rebasing, and other common Git operations.
-
-      Magit is not a complete interface to Git; it just aims to make the
-      most common Git operations convenient. Thus, Magit will likely not
-      save you from learning Git itself.
-    '';
-
-    maintainers = with stdenv.lib.maintainers; [ simons ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/metaweblog/default.nix b/pkgs/applications/editors/emacs-modes/metaweblog/default.nix
deleted file mode 100644
index 77bfedf62748..000000000000
--- a/pkgs/applications/editors/emacs-modes/metaweblog/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchgit, emacs, xmlRpc }:
-
-stdenv.mkDerivation rec {
-  name = "metaweblog-0.1";
-
-  src = fetchgit {
-    url = https://github.com/punchagan/metaweblog.git;
-    rev = "ceda65048afaa4c7596c7f50ced998c59ef41167";
-    sha256 = "a4c10bb1b4be574e560f87d5f07da4e24e5fffe9ecc83e6d4f9325f3a7eb1e2f";
-  };
-
-  buildInputs = [ emacs ];
-  propagatedUserEnvPkgs = [ xmlRpc ];
-
-  buildPhase = ''
-    emacs -L . -L ${xmlRpc}/share/emacs/site-lisp --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el* $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "an emacs library to access metaweblog based weblogs";
-    homepage = https://github.com/punchagan/metaweblog;
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/offlineimap/default.nix b/pkgs/applications/editors/emacs-modes/offlineimap/default.nix
deleted file mode 100644
index d94da4f88d9e..000000000000
--- a/pkgs/applications/editors/emacs-modes/offlineimap/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, fetchgit, emacs }:
-
-stdenv.mkDerivation rec {
-  rev = "646482203aacdf847d57d0a96263fddcfc33fb61";
-  name = "emacs-offlineimap-${rev}";
-
-  src = fetchgit {
-    inherit rev;
-    url = "git://git.naquadah.org/offlineimap-el.git";
-    sha256 = "0az4llfgva4wvpljyc5s2m7ggfnj06ssp32x8bncr5fzksha3r7b";
-  };
-
-  buildInputs = [ emacs ];
-
-  installPhase = ''
-    substituteInPlace offlineimap.el --replace "Machine.MachineUI" "machineui"
-    emacs --batch -f batch-byte-compile offlineimap.el
-    install -d $out/share/emacs/site-lisp
-    install offlineimap.el offlineimap.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "OfflineIMAP support for Emacs";
-    homepage = "http://julien.danjou.info/projects/emacs-packages#offlineimap";
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.garbas ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/org/default.nix b/pkgs/applications/editors/emacs-modes/org/default.nix
deleted file mode 100644
index c7ad1c7049be..000000000000
--- a/pkgs/applications/editors/emacs-modes/org/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ fetchurl, stdenv, emacs, texinfo, which, texLive, texLiveCMSuper
-, texLiveAggregationFun }:
-
-stdenv.mkDerivation rec {
-  name = "org-8.2.10";
-
-  src = fetchurl {
-    url = "http://orgmode.org/${name}.tar.gz";
-    sha256 = "1xm8n8zwr3676rl4pd32k61rd7rimlihhrw5a7r4z7r154c4a2fz";
-  };
-
-  buildInputs = [ emacs ];
-  nativeBuildInputs = [ (texLiveAggregationFun { paths=[ texinfo texLive texLiveCMSuper ]; }) ];
-
-  configurePhase =
-    '' sed -i mk/default.mk \
-           -e "s|^prefix\t=.*$|prefix=$out/share|g"
-    '';
-
-  postBuild =
-    '' make doc
-    '';
-
-  installPhase =
-    '' make install install-info
-
-       mkdir -p "$out/share/doc/${name}"
-       cp -v doc/org*.{html,pdf,txt} "$out/share/doc/${name}"
-
-       mkdir -p "$out/share/org"
-       cp -R contrib "$out/share/org/contrib"
-    '';
-
-  meta = {
-    description = "Org-Mode, an Emacs mode for notes, project planning, and authoring";
-
-    longDescription =
-      '' Org-mode is for keeping notes, maintaining ToDo lists, doing project
-         planning, and authoring with a fast and effective plain-text system.
-
-         This package contains a version of Org-mode typically more recent
-         than that found in GNU Emacs.
-      '';
-
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    maintainers = with stdenv.lib.maintainers; [ chaoflow pSub ];
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/org2blog/default.nix b/pkgs/applications/editors/emacs-modes/org2blog/default.nix
deleted file mode 100644
index 5c1aec7e02b7..000000000000
--- a/pkgs/applications/editors/emacs-modes/org2blog/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, fetchgit, emacs, org, xmlRpc, metaweblog }:
-
-stdenv.mkDerivation rec {
-  name = "org2blog-0.8.1";
-
-  src = fetchgit {
-    url = https://github.com/punchagan/org2blog.git;
-    rev = "5f573ff3e4007c16517a5fe28c4f5d8dde3f8a77";
-    sha256 = "e83c08ceece92bb507be70046db4a7fa87a4af34ad3f84a727e0bd6a1dd99a33";
-  };
-
-  buildInputs = [ emacs ];
-  propagatedUserEnvPkgs = [ org xmlRpc metaweblog ];
-
-  buildPhase = ''
-    emacs -L . -L ${org}/share/emacs/site-lisp/org \
-               -L ${xmlRpc}/share/emacs/site-lisp \
-               -L ${metaweblog}/share/emacs/site-lisp \
-               --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el* $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Publish directly from Emacs’ org-mode to WordPress blogs";
-    homepage = https://github.com/punchagan/org2blog;
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/pcache/default.nix b/pkgs/applications/editors/emacs-modes/pcache/default.nix
deleted file mode 100644
index f4dcf03dee84..000000000000
--- a/pkgs/applications/editors/emacs-modes/pcache/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchgit, emacs }:
-
-stdenv.mkDerivation rec {
-  name = "pcache-0.2.3";
-
-  src = fetchgit {
-    url = "https://github.com/sigma/pcache.git";
-    rev = "fa8f863546e2e8f2fc0a70f5cc766a7f584e01b6";
-    sha256 = "f7cdad5a729b24f96ec69db4adfd19daf45c27aaf3a0267385b252cb2e59daa0";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs --batch -f batch-byte-compile pcache.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install pcache.el pcache.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Persistent caching for Emacs";
-    homepage = https://github.com/sigma/pcache.el;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/php/builder.sh b/pkgs/applications/editors/emacs-modes/php/builder.sh
deleted file mode 100644
index 85c448480571..000000000000
--- a/pkgs/applications/editors/emacs-modes/php/builder.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/share/emacs/site-lisp
-cd $out/share/emacs/site-lisp
-tar xvfz $src
-mv php-mode-*/* .
-rmdir php-mode-*
diff --git a/pkgs/applications/editors/emacs-modes/php/default.nix b/pkgs/applications/editors/emacs-modes/php/default.nix
deleted file mode 100644
index 2b3cf7b29712..000000000000
--- a/pkgs/applications/editors/emacs-modes/php/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  name = "php-mode-1.5.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/php-mode/${name}.tar.gz";
-    sha256 = "1bffgg4rpiggxqc1hvjcby24sfyzj5728zg7r6f4v6a126a7kcfq";
-  };
-
-  builder = ./builder.sh;
-}
diff --git a/pkgs/applications/editors/emacs-modes/quack/default.nix b/pkgs/applications/editors/emacs-modes/quack/default.nix
deleted file mode 100644
index 95634a24ded4..000000000000
--- a/pkgs/applications/editors/emacs-modes/quack/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ fetchurl, stdenv, emacs }:
-
-stdenv.mkDerivation {
-  name = "quack-0.39";
-
-  src = fetchurl {
-    # XXX: Upstream URL is not versioned, which might eventually break this.
-    url = "http://www.neilvandyke.org/quack/quack.el";
-    sha256 = "1q5bsllxkibiddwp32306flqm8s3caffnpbqz5ka260avllp4jj5";
-  };
-
-  buildInputs = [ emacs ];
-
-  unpackPhase = "true";
-  configurePhase = "true";
-  installPhase = "true";
-
-  buildPhase = ''
-    emacsDir="$out/share/emacs/site-lisp"
-
-    mkdir -p "$emacsDir"
-    cp -v "$src" "$emacsDir/quack.el"
-    emacs --batch -f batch-byte-compile "$emacsDir/quack.el"
-  '';
-
-  meta = {
-    description = "Enhanced Emacs support for editing and running Scheme code";
-    homepage = http://www.neilvandyke.org/quack/;
-    license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix b/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
deleted file mode 100644
index 2b4223cdc1fd..000000000000
--- a/pkgs/applications/editors/emacs-modes/rainbow-delimiters/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-let version = "1.3.13";
-
-in stdenv.mkDerivation {
-  name = "emacs-rainbow-delimiters-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/jlr/rainbow-delimiters/archive/${version}.tar.gz";
-    sha256 = "075j3nsk4jm0rs5671n28c1wksrfbvpl9a4f89kzcd7sk1h6ncvl";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-}
diff --git a/pkgs/applications/editors/emacs-modes/rect-mark/default.nix b/pkgs/applications/editors/emacs-modes/rect-mark/default.nix
deleted file mode 100644
index 1f218439a5ff..000000000000
--- a/pkgs/applications/editors/emacs-modes/rect-mark/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-stdenv.mkDerivation rec {
-  name = "rect-mark-1.4";
-
-  src = fetchurl {
-    url = "http://emacswiki.org/emacs/download/rect-mark.el";
-    sha256 = "0pyyg53z9irh5jdfvh2qp4pm8qrml9r7lh42wfmdw6c7f56qryh8";
-  };
-
-  phases = [ "buildPhase" "installPhase"];
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    cp $src rect-mark.el
-    emacs --batch -f batch-byte-compile rect-mark.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install rect-mark.el* $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Mark a rectangle of text with highlighting";
-    homepage = http://emacswiki.org/emacs/RectangleMark;
-    license = stdenv.lib.licenses.gpl2Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/rudel/default.nix b/pkgs/applications/editors/emacs-modes/rudel/default.nix
deleted file mode 100644
index 787f5df6eb04..000000000000
--- a/pkgs/applications/editors/emacs-modes/rudel/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{stdenv, fetchurl}:
-
-let
-    version = "0.2-4";
-in
-stdenv.mkDerivation
-{
-  name = "rudel-${version}";
-  src = fetchurl
-  {
-    url = "mirror://sourceforge/rudel/rudel-${version}.tar.gz";
-    sha256 = "68247bfb702d929877f6d098932e8b0ca45c573a3510187e1ccc43e5ea194f25";
-  };
-
-  installPhase = ''
-    for n in . obby zeroconf jupiter; do
-      mkdir -p "$out/share/emacs/site-lisp/$n";
-      cp $n/*.el "$out/share/emacs/site-lisp/$n/";
-    done
-    install -D -m444 doc/card.pdf "$out/share/doc/rudel/card.pdf"
-  '';
-
-  meta = {
-    homepage = "http://rudel.sourceforge.net/";
-    description = "Rudel is a collaborative editing environment for GNU Emacs";
-    license = "GPL";
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/s/default.nix b/pkgs/applications/editors/emacs-modes/s/default.nix
deleted file mode 100644
index b818348939e8..000000000000
--- a/pkgs/applications/editors/emacs-modes/s/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-let version = "1.9.0";
-
-in stdenv.mkDerivation {
-  name = "emacs-s-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/magnars/s.el/archive/${version}.tar.gz";
-    sha256 = "1gah2k577gvnmxlpw7zrz0jr571vghzhdv2hbgchlgah07czd091";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-}
diff --git a/pkgs/applications/editors/emacs-modes/sbt-mode/default.nix b/pkgs/applications/editors/emacs-modes/sbt-mode/default.nix
deleted file mode 100644
index 092026aca88a..000000000000
--- a/pkgs/applications/editors/emacs-modes/sbt-mode/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, emacs, unzip }:
-
-stdenv.mkDerivation {
-
-  name = "sbt-mode-2014-06-05";
-
-  src = fetchurl {
-    url = "https://github.com/hvesalai/sbt-mode/archive/676f22d9658989de401d299ed0250db9b911574d.zip";
-    sha256 = "0b8qrr3yp48ggl757d3a6bz633mbf4zxqpcwsh47b1ckiwa3nb2h";
-  };
-
-  buildInputs = [ unzip emacs ];
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp -v *.el *.elc "$out/share/emacs/site-lisp/"
-  '';
-
-  meta = {
-    homepage = "https://github.com/hvesalai/scala-mode2";
-    description = "An Emacs mode for editing Scala code";
-    license = "permissive";
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/scala-mode/v1.nix b/pkgs/applications/editors/emacs-modes/scala-mode/v1.nix
deleted file mode 100644
index f82d467066a6..000000000000
--- a/pkgs/applications/editors/emacs-modes/scala-mode/v1.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ fetchsvn, stdenv, emacs }:
-
-let revision = "17339"; in
-stdenv.mkDerivation rec {
-  name = "scala-mode-r${revision}";
-
-  src = fetchsvn {
-    url = "http://lampsvn.epfl.ch/svn-repos/scala/scala-tool-support/trunk/src/emacs";
-    rev = revision;
-    sha256 = "05g3xk2mxkqwdnyvxklnrdyhppkvhfs2fd21blhzbhf474cgqlyh";
-  };
-
-  buildInputs = [ emacs ];
-
-  installPhase =
-    '' mkdir -p "$out/share/emacs/site-lisp"
-       cp -v *.el *.elc "$out/share/emacs/site-lisp"
-    '';
-
-  meta = {
-    description = "An Emacs mode for editing Scala code";
-
-    homepage = http://www.scala-lang.org/node/354;
-
-    # non-copyleft, BSD-style
-    license = "permissive";
-
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/scala-mode/v2.nix b/pkgs/applications/editors/emacs-modes/scala-mode/v2.nix
deleted file mode 100644
index 75861b0a9884..000000000000
--- a/pkgs/applications/editors/emacs-modes/scala-mode/v2.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, emacs, unzip }:
-
-stdenv.mkDerivation {
-
-  name = "scala-mode2-2014-07-01";
-
-  src = fetchurl {
-    url = "https://github.com/hvesalai/scala-mode2/archive/c154f1623f4696d26e1c88d19170e67bf6825837.zip";
-    sha256 = "0fyxdpwz55n4c87v4ijqlbv6w1rybg5qrgsc40f6bs6sd747scy5";
-  };
-
-  buildInputs = [ unzip emacs ];
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp -v *.el *.elc "$out/share/emacs/site-lisp/"
-  '';
-
-  meta = {
-    homepage = "https://github.com/hvesalai/scala-mode2";
-    description = "An Emacs mode for editing Scala code";
-    license = "permissive";
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix b/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix
deleted file mode 100644
index b8838fac980f..000000000000
--- a/pkgs/applications/editors/emacs-modes/structured-haskell-mode/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ cabal, emacs, haskellMode, haskellSrcExts }:
-
-cabal.mkDerivation (self: {
-  pname = "structured-haskell-mode";
-  version = "1.0.4";
-  sha256 = "1402wx27py7292ad7whsb13ywv71k36501jpfrn2p0v7knzknj8z";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ haskellSrcExts haskellMode ];
-  buildTools = [ emacs ];
-  postInstall = ''
-    emacs -L elisp -L ${haskellMode}/share/emacs/site-lisp \
-      --batch -f batch-byte-compile "elisp/"*.el
-    install -d $out/share/emacs/site-lisp
-    install "elisp/"*.el "elisp/"*.elc  $out/share/emacs/site-lisp
-  '';
-  meta = {
-    homepage = "https://github.com/chrisdone/structured-haskell-mode";
-    description = "Structured editing Emacs mode for Haskell";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix b/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix
deleted file mode 100644
index aa27e302e5d6..000000000000
--- a/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{stdenv, fetchgit, emacs}:
-
-stdenv.mkDerivation rec {
-  name = "sunrise-commander-6r435";
-
-  src = fetchgit {
-    url = https://github.com/escherdragon/sunrise-commander.git;
-    rev = "7a44ca7abd9fe79f87934c78d00dc2a91419a4f1";
-    sha256 = "2909beccc9daaa79e70876ac6547088c2459b624c364dda1886fe4d7adc7708b";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/emacs/site-lisp
-    install *.el* $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Two-pane file manager for Emacs based on Dired and inspired by MC";
-    homepage = http://www.emacswiki.org/emacs/Sunrise_Commander;
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/tuareg/default.nix b/pkgs/applications/editors/emacs-modes/tuareg/default.nix
deleted file mode 100644
index 364daed439d2..000000000000
--- a/pkgs/applications/editors/emacs-modes/tuareg/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, fetchzip, emacs }:
-
-# this package installs the emacs-mode which
-# resides in the ocaml compiler sources.
-
-let version = "2.0.9";
-
-in stdenv.mkDerivation {
-  name = "tuareg-mode-${version}";
-  src = fetchzip {
-    url = "https://github.com/ocaml/tuareg/releases/download/${version}/tuareg-${version}.tar.gz";
-    sha256 = "1rd7ai1wn476zfkkxv2xk72bbzi4d9c17gngd35882q4b5vzp756";
-  }; 
-
-  buildInputs = [ emacs ];
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp *.el *.elc  "$out/share/emacs/site-lisp"
-  '';
-
-  meta = {
-    homepage =  https://github.com/ocaml/tuareg;
-    description = "OCaml mode package for Emacs";
-    platforms = stdenv.lib.platforms.unix;
-    license = stdenv.lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/writegood/default.nix b/pkgs/applications/editors/emacs-modes/writegood/default.nix
deleted file mode 100644
index 6d0631a4cb83..000000000000
--- a/pkgs/applications/editors/emacs-modes/writegood/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-let version = "2.0.2";
-
-in stdenv.mkDerivation {
-  name = "writegood-mode-${version}";
-  src = fetchurl {
-    url = "https://github.com/bnbeckwith/writegood-mode/archive/v${version}.tar.gz";
-    sha256 = "1ilbqj24vzpfh9n1wph7idj0914ga290jkpv9kr1pff3a0v5hf6k";
-  };
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    emacs -L . --batch -f batch-byte-compile *.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Emacs minor mode that aids in finding common writing problems";
-    homepage = https://github.com/bnbeckwith/writegood-mode;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.pSub ];
-    license = stdenv.lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/applications/editors/emacs-modes/xml-rpc/default.nix b/pkgs/applications/editors/emacs-modes/xml-rpc/default.nix
deleted file mode 100644
index 661430516b70..000000000000
--- a/pkgs/applications/editors/emacs-modes/xml-rpc/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{stdenv, fetchurl, emacs}:
-
-stdenv.mkDerivation rec {
-  name = "xml-rpc-1.6.8";
-
-  src = fetchurl {
-    url = https://launchpadlibrarian.net/40270196/xml-rpc.el;
-    sha256 = "0i8hf90yhrjwqrv7q1f2g1cff6ld8apqkka42fh01wkdys1fbm7b";
-  };
-
-  phases = [ "buildPhase" "installPhase"];
-
-  buildInputs = [ emacs ];
-
-  buildPhase = ''
-    cp $src xml-rpc.el
-    emacs --batch -f batch-byte-compile xml-rpc.el
-  '';
-
-  installPhase = ''
-    install -d $out/share/emacs/site-lisp
-    install xml-rpc.el* $out/share/emacs/site-lisp
-  '';
-
-  meta = {
-    description = "Elisp implementation of clientside XML-RPC";
-    homepage = https://launchpad.net/xml-rpc-el;
-    license = stdenv.lib.licenses.gpl3Plus;
-
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f139b9d7b76b..e9d51b946fad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10303,9 +10303,7 @@ let
   elvis = callPackage ../applications/editors/elvis { };
 
   emacs = emacs24;
-  emacsPackages = emacs24Packages;
-  emacsPackagesNg = emacs24PackagesNg;
-  emacsMelpa = emacs24PackagesNg; # for backward compatibility
+  emacs-packages = emacs24-packages;
 
   emacs24 = callPackage ../applications/editors/emacs-24 {
     # use override to enable additional features
@@ -10331,182 +10329,12 @@ let
   });
   emacs24Macport = self.emacs24Macport_24_5;
 
-  emacsPackagesGen = emacs: self: let callPackage = newScope self; in rec {
+  emacs-packages-gen = emacs: callPackage ./emacs-packages.nix {
     inherit emacs;
-
-    autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
-
-    bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
-
-    bbdb3 = callPackage ../applications/editors/emacs-modes/bbdb/3.nix {};
-
-    cedet = callPackage ../applications/editors/emacs-modes/cedet { };
-
-    calfw = callPackage ../applications/editors/emacs-modes/calfw { };
-
-    coffee = callPackage ../applications/editors/emacs-modes/coffee { };
-
-    colorTheme = callPackage ../applications/editors/emacs-modes/color-theme { };
-
-    colorThemeSolarized = callPackage ../applications/editors/emacs-modes/color-theme-solarized { };
-
-    cryptol = callPackage ../applications/editors/emacs-modes/cryptol { };
-
-    cua = callPackage ../applications/editors/emacs-modes/cua { };
-
-    d = callPackage ../applications/editors/emacs-modes/d { };
-
-    darcsum = callPackage ../applications/editors/emacs-modes/darcsum { };
-
-    dash = callPackage ../applications/editors/emacs-modes/dash { };
-
-    # ecb = callPackage ../applications/editors/emacs-modes/ecb { };
-
-    emacsClangCompleteAsync = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
-
-    emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
-
-    emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
-
-    emms = callPackage ../applications/editors/emacs-modes/emms { };
-
-    ensime = callPackage ../applications/editors/emacs-modes/ensime { };
-
-    ess = callPackage ../applications/editors/emacs-modes/ess { };
-
-    flycheck = callPackage ../applications/editors/emacs-modes/flycheck { };
-
-    flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
-
-    gh = callPackage ../applications/editors/emacs-modes/gh { };
-
-    graphvizDot = callPackage ../applications/editors/emacs-modes/graphviz-dot { };
-
-    gist = callPackage ../applications/editors/emacs-modes/gist { };
-
-    gitModes = callPackage ../applications/editors/emacs-modes/git-modes { };
-
-    haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
-    haskellModeGit = lowPrio (callPackage ../applications/editors/emacs-modes/haskell/git.nix { });
-
-    hsc3Mode = callPackage ../applications/editors/emacs-modes/hsc3 { };
-
-    hol_light_mode = callPackage ../applications/editors/emacs-modes/hol_light { };
-
-    htmlize = callPackage ../applications/editors/emacs-modes/htmlize { };
-
-    icicles = callPackage ../applications/editors/emacs-modes/icicles { };
-
-    idris = callPackage ../applications/editors/emacs-modes/idris { };
-
-    jabber = callPackage ../applications/editors/emacs-modes/jabber { };
-
-    jade = callPackage ../applications/editors/emacs-modes/jade { };
-
-    jdee = callPackage ../applications/editors/emacs-modes/jdee { };
-
-    js2 = callPackage ../applications/editors/emacs-modes/js2 { };
-
-    let-alist = callPackage ../applications/editors/emacs-modes/let-alist { };
-
-    logito = callPackage ../applications/editors/emacs-modes/logito { };
-
-    loremIpsum = callPackage ../applications/editors/emacs-modes/lorem-ipsum { };
-
-    magit = callPackage ../applications/editors/emacs-modes/magit { };
-
-    maudeMode = callPackage ../applications/editors/emacs-modes/maude { };
-
-    metaweblog = callPackage ../applications/editors/emacs-modes/metaweblog { };
-
-    notmuch = lowPrio (pkgs.notmuch.override { inherit emacs; });
-
-    ocamlMode = callPackage ../applications/editors/emacs-modes/ocaml { };
-
-    offlineimap = callPackage ../applications/editors/emacs-modes/offlineimap {};
-
-    # This is usually a newer version of Org-Mode than that found in GNU Emacs, so
-    # we want it to have higher precedence.
-    org = hiPrio (callPackage ../applications/editors/emacs-modes/org { });
-
-    org2blog = callPackage ../applications/editors/emacs-modes/org2blog { };
-
-    pcache = callPackage ../applications/editors/emacs-modes/pcache { };
-
-    phpMode = callPackage ../applications/editors/emacs-modes/php { };
-
-    prologMode = callPackage ../applications/editors/emacs-modes/prolog { };
-
-    proofgeneral_4_2 = callPackage ../applications/editors/emacs-modes/proofgeneral/4.2.nix {
-      texinfo = texinfo4 ;
-      texLive = pkgs.texLiveAggregationFun {
-        paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
-      };
-    };
-    proofgeneral_4_3_pre = callPackage ../applications/editors/emacs-modes/proofgeneral/4.3pre.nix {
-      texinfo = texinfo4 ;
-      texLive = pkgs.texLiveAggregationFun {
-        paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
-      };
-    };
-    proofgeneral = self.proofgeneral_4_2;
-
-    quack = callPackage ../applications/editors/emacs-modes/quack { };
-
-    rainbowDelimiters = callPackage ../applications/editors/emacs-modes/rainbow-delimiters { };
-
-    rectMark = callPackage ../applications/editors/emacs-modes/rect-mark { };
-
-    remember = callPackage ../applications/editors/emacs-modes/remember { };
-
-    rudel = callPackage ../applications/editors/emacs-modes/rudel { };
-
-    s = callPackage ../applications/editors/emacs-modes/s { };
-
-    sbtMode = callPackage ../applications/editors/emacs-modes/sbt-mode { };
-
-    scalaMode1 = callPackage ../applications/editors/emacs-modes/scala-mode/v1.nix { };
-    scalaMode2 = callPackage ../applications/editors/emacs-modes/scala-mode/v2.nix { };
-
-    stratego = callPackage ../applications/editors/emacs-modes/stratego { };
-
-    structuredHaskellMode = callPackage ../applications/editors/emacs-modes/structured-haskell-mode {
-      inherit (haskellPackages) cabal ;
-      haskellSrcExts = haskellPackages.haskellSrcExts_1_15_0_1;
-    };
-
-    sunriseCommander = callPackage ../applications/editors/emacs-modes/sunrise-commander { };
-
-    tuaregMode = callPackage ../applications/editors/emacs-modes/tuareg { };
-
-    writeGood = callPackage ../applications/editors/emacs-modes/writegood { };
-
-    xmlRpc = callPackage ../applications/editors/emacs-modes/xml-rpc { };
-
-    cask = callPackage ../applications/editors/emacs-modes/cask { };
-  };
-
-  emacs24Packages = recurseIntoAttrs (emacsPackagesGen emacs24 pkgs.emacs24Packages);
-
-  emacsPackagesNgGen = emacs: import ./emacs-packages.nix {
-    overrides = (config.emacsPackageOverrides or (p: {})) pkgs;
-
-    inherit lib stdenv fetchurl fetchgit fetchFromGitHub emacs;
-
-    trivialBuild = import ../build-support/emacs/trivial.nix {
-      inherit lib stdenv emacs texinfo;
-    };
-
-    melpaBuild = import ../build-support/emacs/melpa.nix {
-      inherit lib stdenv fetchurl emacs texinfo;
-    };
-
-    external = {
-      inherit (haskellngPackages) ghc-mod structured-haskell-mode Agda;
-    };
+    path = ./emacs-packages.json;
   };
 
-  emacs24PackagesNg = recurseIntoAttrs (emacsPackagesNgGen emacs24);
+  emacs24-packages = recurseIntoAttrs (emacs-packages-gen emacs24);
 
   inherit (gnome3) empathy;
 
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a4f5310ab952..a9796ba97dc4 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -13,1204 +13,345 @@
 #
 # (package-initialize)
 
-{ overrides
+{ emacs, overrides ? (self: super: {})
 
-, lib, stdenv, fetchurl, fetchgit, fetchFromGitHub
+, pkgs, lib, newScope
+, stdenv, texinfo
 
-, emacs
-, trivialBuild
-, melpaBuild
-
-, external
+, path
 }@args:
 
-with lib.licenses;
-
-let self = _self // overrides;
-    callPackage = lib.callPackageWith (self // removeAttrs args ["overrides" "external"]);
-    _self = with self; {
-
-  inherit emacs;
-
-  ## START HERE
-
-  ac-haskell-process = melpaBuild rec {
-    pname   = "ac-haskell-process";
-    version = "0.5";
-    src = fetchFromGitHub {
-      owner  = "purcell";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0dlrhc1dmzgrjvcnlqvm6clyv0r6zray6qqliqngy14880grghbm";
-    };
-    packageRequires = [ auto-complete haskell-mode ];
-    meta = { license = gpl3Plus; };
-  };
-
-  ace-jump-mode = melpaBuild rec {
-    pname   = "ace-jump-mode";
-    version = "20140616";
-    src = fetchFromGitHub {
-      owner  = "winterTTr";
-      repo   = pname;
-      rev    = "8351e2df4fbbeb2a4003f2fb39f46d33803f3dac";
-      sha256 = "17axrgd99glnl6ma4ls3k01ysdqmiqr581wnrbsn3s4gp53mm2x6";
-    };
-    meta = {
-      description = "Advanced cursor movements mode for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
-  ag = melpaBuild rec {
-    pname   = "ag";
-    version = "0.44";
-    src = fetchFromGitHub {
-      owner  = "Wilfred";
-      repo   = "${pname}.el";
-      rev    = version;
-      sha256 = "19y5w9m2flp4as54q8yfngrkri3kd7fdha9pf2xjgx6ryflqx61k";
-    };
-    packageRequires = [ dash s ];
-    meta = { license = gpl3Plus; };
-  };
-
-  agda2-mode = with external; trivialBuild {
-    pname = "agda-mode";
-    version = Agda.version;
-
-    phases = [ "buildPhase" "installPhase" ];
-
-    # already byte-compiled by Agda builder
-    buildPhase = ''
-      agda=`${Agda}/bin/agda-mode locate`
-      cp `dirname $agda`/*.el* .
-    '';
-
-    meta = {
-      description = "Agda2-mode for Emacs extracted from Agda package";
-      longDescription = ''
-        Wrapper packages that liberates init.el from `agda-mode locate` magic.
-        Simply add this to user profile or systemPackages and do `(require 'agda2)` in init.el.
-      '';
-      homepage = Agda.meta.homepage;
-      license = Agda.meta.license;
-    };
-  };
-
-  alert = melpaBuild rec {
-    pname = "alert";
-    version = "1.2";
-    src = fetchFromGitHub {
-      owner = "jwiegley";
-      repo  = pname;
-      rev   = "v${version}";
-      sha256 = "1vpc3q40m6dcrslki4bg725j4kv6c6xfxwjjl1ilg7la49fwwf26";
-    };
-    packageRequires = [ gntp log4e ];
-    meta = { license = gpl2Plus; };
-  };
-
-  anzu = melpaBuild rec {
-    pname = "anzu";
-    version = "0.52";
-    src = fetchFromGitHub {
-      owner = "syohex";
-      repo  = "emacs-anzu";
-      rev = "f41db6225d8fb983324765aa42c94d3ee379a49f";
-      sha256 = "1mn20swasrl8kr557r1850vr1q0gcnwlxxafnc6lq5g01kjfcdxd";
-    };
-    meta = {
-      description = "Show number of matches in Emacs mode-line while searching";
-      longDescription = ''
-        anzu.el is an Emacs port of anzu.vim. anzu.el provides a minor
-        mode which displays current match and total matches information
-        in the mode-line in various search mode.
-      '';
-      homepage = https://github.com/syohex/emacs-anzu/;
-      license = gpl3Plus;
-    };
-  };
-
-  apel = melpaBuild rec {
-    pname = "apel";
-    version = "10.8";
-    src = fetchFromGitHub {
-      owner  = "wanderlust";
-      repo   = pname;
-      rev    = "8402e59eadb580f59969114557b331b4d9364f95";
-      sha256 = "0sdxnf4b8rqs1cbjxh23wvxmj7ll3zddv8yfdgif6zmgyy8xhc9m";
-    };
-    files = [
-      "alist.el" "apel-ver.el" "broken.el" "calist.el"
-      "emu.el" "filename.el" "install.el" "inv-23.el" "invisible.el"
-      "mcharset.el" "mcs-20.el" "mcs-e20.el" "mule-caesar.el"
-      "path-util.el" "pccl-20.el" "pccl.el" "pces-20.el" "pces-e20.el"
-      "pces.el" "pcustom.el" "poe.el" "poem-e20.el" "poem-e20_3.el"
-      "poem.el" "product.el" "pym.el" "richtext.el" "static.el"
-    ];
-    meta = {
-      description = "A Portable Emacs Library";
-      license = gpl3Plus; # probably
-    };
-  };
-
-  async = melpaBuild rec {
-    pname   = "async";
-    version = "1.2";
-    src = fetchFromGitHub {
-      owner  = "jwiegley";
-      repo   = "emacs-async";
-      rev    = "v${version}";
-      sha256 = "1j6mbvvbnm2m1gpsy9ipxiv76b684nn57yssbqdyiwyy499cma6q";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  auctex = melpaBuild rec {
-    pname   = "auctex";
-    version = "11.87.7";
-    src = fetchurl {
-      url    = "http://elpa.gnu.org/packages/${pname}-${version}.tar";
-      sha256 = "07bhw8zc3d1f2basjy80njmxpsp4f70kg3ynkch9ghlai3mm2b7n";
-    };
-    buildPhase = ''
-      cp $src ${pname}-${version}.tar
-    '';
-    meta = { license = gpl3Plus; };
-  };
-
-  auto-complete = melpaBuild rec {
-    pname = "auto-complete";
-    version = "1.4.0";
-    src = fetchFromGitHub {
-      owner = pname;
-      repo  = pname;
-      rev   = "v${version}";
-      sha256 = "050lb8qjq7ra35mqp6j6qkwbvq5zj3yhz73aym5kf1vjd42rmjcw";
-    };
-    packageRequires = [ popup ];
-    meta = {
-      description = "Auto-complete extension for Emacs";
-      homepage = http://cx4a.org/software/auto-complete/;
-      license = gpl3Plus;
-      platforms = lib.platforms.all;
-    };
-  };
-
-  bind-key = melpaBuild {
-    pname   = "bind-key";
-    version = "20150317";
-    src = fetchFromGitHub {
-      owner  = "jwiegley";
-      repo   = "use-package";
-      rev    = "b836266ddfbc835efdb327ecb389ff9e081d7c55";
-      sha256 = "187wnqqm5g43cg8b6a9rbd9ncqad5fhjb96wjszbinjh1mjxyh7i";
-    };
-    files = [ "bind-key.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  browse-kill-ring = melpaBuild rec {
-    pname   = "browse-kill-ring";
-    version = "20140104";
-    src = fetchFromGitHub {
-      owner  = pname;
-      repo   = pname;
-      rev    = "f81ca5f14479fa9e938f89bf8f6baa3c4bdfb755";
-      sha256 = "149g4qs5dqy6yzdj5smb39id5f72bz64qfv5bjf3ssvhwl2rfba8";
-    };
-    meta = {
-      description = "Interactively insert items from Emacs kill-ring";
-      homepage = https://github.com/browse-kill-ring/browse-kill-ring/;
-      license = gpl2Plus;
-    };
-  };
-
-  caml = melpaBuild rec {
-    pname   = "caml";
-    version = "4.2.1"; # TODO: emacs doesn't seem to like 02 as a version component..
-    src = fetchFromGitHub {
-      owner  = "ocaml";
-      repo   = "ocaml";
-      rev    = "4.02.1";
-      sha256 = "05lms9qhcnwgi7k034kiiic58c9da22r32mpak0ahmvp5fylvjpb";
-    };
-    fileSpecs = [ "emacs/*.el" ];
-    configurePhase = "true";
-    meta = { license = gpl2Plus; };
-  };
-
-  change-inner = melpaBuild rec {
-    pname   = "change-inner";
-    version = "20130208";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "${pname}.el";
-      rev    = "6374b745ee1fd0302ad8596cdb7aca1bef33a730";
-      sha256 = "1fv8630bqbmfr56zai08f1q4dywksmghhm70084bz4vbs6rzdsbq";
-    };
-    packageRequires = [ expand-region ];
-    meta = { license = gpl3Plus; };
-  };
-
-  circe = melpaBuild rec {
-    pname   = "circe";
-    version = "1.5";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = "circe";
-      rev    = "v${version}";
-      sha256 = "08dsv1dzgb9jx076ia7xbpyjpaxn1w87h6rzlb349spaydq7ih24";
-    };
-    packageRequires = [ lcs lui ];
-    fileSpecs = [ "lisp/circe*.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  company = melpaBuild rec {
-    pname   = "company";
-    version = "0.8.12";
-    src = fetchFromGitHub {
-      owner  = "company-mode";
-      repo   = "company-mode";
-      rev    = version;
-      sha256 = "08rrjfp2amgya1hswjz3vd5ja6lg2nfmm7454p0h1naz00hlmmw0";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  company-ghc = melpaBuild rec {
-    pname   = "company-ghc";
-    version = "0.1.10";
-    src = fetchFromGitHub {
-      owner  = "iquiw";
-      repo   = "company-ghc";
-      rev    = "v${version}";
-      sha256 = "0lzwmjf91fxhkknk4z9m2v6whk1fzpa7n1rspp61lwmyh5gakj3x";
-    };
-    packageRequires = [ company ghc-mod ];
-    meta = {
-      description = "company-mode completion backend for haskell-mode via ghc-mod";
-      license = gpl3Plus;
-    };
-  };
-
-  dash = melpaBuild rec {
-    pname   = "dash";
-    version = "2.9.0";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "${pname}.el";
-      rev    = version;
-      sha256 = "1lg31s8y6ljsz6ps765ia5px39wim626xy8fbc4jpk8fym1jh7ay";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  deferred = melpaBuild rec {
-    version = "0.3.2";
-    pname = "deferred";
-
-    src = fetchFromGitHub {
-      owner = "kiwanami";
-      repo = "emacs-${pname}";
-      rev = "896d4b53210289afe489e1ee7db4e12cb9248109";
-      sha256 = "0ysahdyvlg240dynwn23kk2d9kb432zh2skr1gydm3rxwn6f18r0";
-    };
-
-    meta = {
-      description = "Simple asynchronous functions for emacs-lisp";
-      longDescription = ''
-        deferred.el provides facilities to manage asynchronous tasks.
-        The API and implementations were translated from JSDeferred (by cho45)
-         and Mochikit.Async (by Bob Ippolito) in JavaScript.
-      '';
-      homepage =  https://github.com/kiwanami/emacs-deferred;
-      license = gpl3Plus;
-    };
-  };
-
-  diminish = melpaBuild rec {
-    pname   = "diminish";
-    version = "0.44";
-    src = fetchFromGitHub {
-      owner  = "emacsmirror";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0hshw7z5f8pqxvgxw74kbj6nvprsgfvy45fl854xarnkvqcara09";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  epl = melpaBuild rec {
-    pname   = "epl";
-    version = "20140823";
-    src = fetchFromGitHub {
-      owner  = "cask";
-      repo   = pname;
-      rev    = "63c78c08e345455f3d4daa844fdc551a2c18024e";
-      sha256 = "04a2aq8dj2cmy77vw142wcmnjvqdbdsp6z0psrzz2qw0b0am03li";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  evil-god-state = melpaBuild rec {
-    pname   = "evil-god-state";
-    version = "20140830";
-    src = fetchFromGitHub {
-      owner  = "gridaphobe";
-      repo   = pname;
-      rev    = "234a9b6f500ece89c3dfb5c1df5baef6963e4566";
-      sha256 = "16v6dpw1hibrkf9hga88gv5axvp1pajd67brnh5h4wpdy9qvwgyy";
-    };
-    packageRequires = [ evil god-mode ];
-    meta = { license = gpl3Plus; };
-  };
-
-  evil-indent-textobject = melpaBuild rec {
-    pname   = "evil-indent-textobject";
-    version = "0.2";
-    src = fetchFromGitHub {
-      owner  = "cofi";
-      repo   = pname;
-      rev    = "70a1154a531b7cfdbb9a31d6922482791e20a3a7";
-      sha256 = "0nghisnc49ivh56mddfdlcbqv3y2vqzjvkpgwv3zp80ga6ghvdmz";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "Textobject for evil based on indentation";
-      license = gpl2Plus;
-    };
-  };
-
-  evil-leader = melpaBuild rec {
-    pname   = "evil-leader";
-    version = "0.4.3";
-    src = fetchFromGitHub {
-      owner  = "cofi";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1k2zinchs0jjllp8zkpggckyy63dkyi5yig3p46vh4w45jdzysk5";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "<leader> key for evil";
-      license = gpl3Plus;
-    };
-  };
-
-  evil-surround = melpaBuild rec {
-    pname   = "evil-surround";
-    version = "20140616";
-    src = fetchFromGitHub {
-      owner  = "timcharper";
-      repo   = pname;
-      rev    = "71f380b6b6ed38f739c0a4740b3d6de0c52f915a";
-      sha256 = "0wrmlmgr4mwxlmmh8blplddri2lpk4g8k3l1vpb5c6a975420qvn";
-    };
-    packageRequires = [ evil ];
-    meta = {
-      description = "surround.vim emulation for Emacs evil mode";
-      license = gpl3Plus;
-    };
-  };
-
-  evil = melpaBuild {
-    pname   = "evil";
-    version = "20141020";
-    src = fetchgit {
-      url = "https://github.com/emacsmirror/evil.git";
-      rev = "999ec15587f85100311c031aa8efb5d50c35afe4";
-      sha256 = "5f67643d19a31172e68f2f195959d33bcd26c2786eb71e67eb27eb52f5bf387a";
-    };
-    packageRequires = [ goto-chg undo-tree ];
-    meta = {
-      description = "Extensible vi layer for Emacs";
-      license = gpl3Plus;
-    };
-  };
-
-  exec-path-from-shell = melpaBuild rec {
-    pname   = "exec-path-from-shell";
-    version = "20141022";
-    src = fetchFromGitHub {
-      owner  = "purcell";
-      repo   = pname;
-      rev    = "e4af0e9b44738e7474c89ed895200b42e6541515";
-      sha256 = "0lxikiqf1jik88lf889q4f4f8kdgg3npciz298x605nhbfd5snbd";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  expand-region = melpaBuild rec {
-    pname   = "expand-region";
-    version = "20141012";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "${pname}.el";
-      rev    = "fa413e07c97997d950c92d6012f5442b5c3cee78";
-      sha256 = "04k0518wfy72wpzsswmncnhd372fxa0r8nbfhmbyfmns8n7sr045";
-    };
-    meta = {
-      description = "Increases the selected region by semantic units in Emacs";
-      license = gpl3Plus;
-    };
-  };
-
-  flim = melpaBuild rec {
-    pname = "flim";
-    version = "1.14.9"; # 20141216
-    src = fetchFromGitHub {
-      owner  = "wanderlust";
-      repo   = pname;
-      rev    = "488a4d70fb4ae57bdd30dc75c2d75579894e28a2";
-      sha256 = "178fhpbyffksr4v3m8jmx4rx2vqyz23qhbyvic5afabxi6lahjfs";
-    };
-    packageRequires = [ apel ];
-    meta = {
-      description = "Email message encoding library for Emacs";
-      license = gpl3Plus; # probably
-    };
-  };
-
-  flycheck-pos-tip = melpaBuild rec {
-    pname   = "flycheck-pos-tip";
-    version = "20140813";
-    src = fetchFromGitHub {
-      owner  = "flycheck";
-      repo   = pname;
-      rev    = "5b3a203bbdb03e4f48d1654efecd71f44376e199";
-      sha256 = "0b4x24aq0jh4j4bjv0fqyaz6hzh3gqf57k9763jj9rl32cc3dpnp";
-    };
-    packageRequires = [ flycheck popup ];
-    meta = { license = gpl3Plus; };
-  };
-
-  flycheck = melpaBuild rec {
-    pname   = "flycheck";
-    version = "0.20";
-    src = fetchFromGitHub {
-      owner  = pname;
-      repo   = pname;
-      rev    = version;
-      sha256 = "0cq7y7ssm6phvx5pfv2yqq4j0yqmm0lhjav7v4a8ql7094cd790a";
-    };
-    packageRequires = [ dash pkg-info ];
-    meta = { license = gpl3Plus; };
-  };
-
-  ghc-mod = melpaBuild rec {
-    pname = "ghc";
-    version = external.ghc-mod.version;
-    src = external.ghc-mod.src;
-    propagatedUserEnvPkgs = [ external.ghc-mod ];
-    fileSpecs = [ "elisp/*.el" ];
-    meta = { license = bsd3; };
-  };
-
-  git-auto-commit-mode = melpaBuild rec {
-    pname = "git-auto-commit-mode";
-    version = "4.4.0";
-    src = fetchFromGitHub {
-      owner  = "ryuslash";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0psmr7749nzxln4b500sl3vrf24x3qijp12ir0i5z4x25k72hrlh";
-    };
-    meta = {
-      description = "Automatically commit to git after each save";
-      license = gpl3Plus;
-    };
-  };
-
-  git-commit-mode = melpaBuild rec {
-    pname = "git-commit-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "git-commit-mode.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  git-rebase-mode = melpaBuild rec {
-    pname = "git-rebase-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "git-rebase-mode.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  git-timemachine = melpaBuild rec {
-    pname = "git-timemachine";
-    version = "2.3";
-    src = fetchFromGitHub {
-      owner  = "pidu";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1lm6rgbzbxnwfn48xr6bg05lb716grfr4nqm8lvjm64nabh5y9bh";
-    };
-    meta = {
-      description = "Step through historic revisions of git controlled files";
-      license = gpl3Plus;
-    };
-  };
-
-  gitattributes-mode = melpaBuild rec {
-    pname = "gitattributes-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "gitattributes-mode.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  gitconfig-mode = melpaBuild rec {
-    pname = "gitconfig-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "gitconfig-mode.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  gitignore-mode = melpaBuild rec {
-    pname = "gitignore-mode";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "git-modes";
-      rev    = version;
-      sha256 = "12a1xs3w2dp1a55qhc01dwjkavklgfqnn3yw85dhi4jdz8r8j7m0";
-    };
-    files = [ "gitignore-mode.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  gntp = melpaBuild rec {
-    pname = "gntp";
-    version = "0.1";
-    src = fetchFromGitHub {
-      owner = "tekai";
-      repo  = "${pname}.el";
-      rev   = "v${version}";
-      sha256 = "1nvyjjjydrimpxy4cpg90si7sr8lmldbhlcm2mx8npklp9pn5y3a";
-    };
-    meta = { license = gpl2Plus; };
-  };
-
-  gnus = melpaBuild rec {
-    pname   = "gnus";
-    version = "20140501";
-    src = fetchgit {
-      url = "http://git.gnus.org/gnus.git";
-      rev = "4228cffcb7afb77cf39678e4a8988a57753502a5";
-      sha256 = "0qd0wpxkz47irxghmdpa524c9626164p8vgqs26wlpbdwyvm64a0";
-    };
-    fileSpecs = [ "lisp/*.el" "texi/*.texi" ];
-    preBuild = ''
-      (cd lisp && make gnus-load.el)
-    '';
-    meta = { license = gpl3Plus; };
-  };
-
-  god-mode = melpaBuild rec {
-    pname   = "god-mode";
-    version = "20140811";
-    src = fetchFromGitHub {
-      owner  = "chrisdone";
-      repo   = pname;
-      rev    = "6b7ae259a58ca1d7776aa4eca9f1092e4c0033e6";
-      sha256 = "1amr98nq82g2d3f3f5wlqm9g38j64avygnsi9rrlbfqz4f71vq7x";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  goto-chg = melpaBuild rec {
-    pname   = "goto-chg";
-    version = "1.6";
-    src = fetchgit {
-      url = "https://gitorious.org/evil/evil.git";
-      rev = "999ec15587f85100311c031aa8efb5d50c35afe4";
-      sha256 = "5f67643d19a31172e68f2f195959d33bcd26c2786eb71e67eb27eb52f5bf387a";
-    };
-    files = [ "lib/goto-chg.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  haskell-mode = melpaBuild rec {
-    pname   = "haskell-mode";
-    version = "13.12";
-    src = fetchFromGitHub {
-      owner  = "haskell";
-      repo   = pname;
-      rev    = "v${version}";
-      sha256 = "1l8sby2626hpp0li23mic3qq8w7jirsp1hd08hkx2z84gvz4j6fz";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  helm-swoop = melpaBuild rec {
-    pname   = "helm-swoop";
-    version = "20141224";
-    src = fetchFromGitHub {
-      owner  = "ShingoFukuyama";
-      repo   = pname;
-      rev    = "06a251f7d7fce2a5719e0862e5855972cd8ab1ae";
-      sha256 = "0nq33ldhbvfbm6jnsxqdf3vwaqrsr2gprkzll081gcyl2s1x0l2m";
-    };
-    packageRequires = [ helm ];
-    meta = { license = gpl3Plus; };
-  };
-
-  helm = melpaBuild rec {
-    pname   = "helm";
-    version = "20150105";
-    src = fetchFromGitHub {
-      owner  = "emacs-helm";
-      repo   = pname;
-      rev    = "e5608ad86e7ca72446a4b1aa0faf604200ffe895";
-      sha256 = "0n2kr6pyzcsi8pq6faxz2y8kicz1gmvj98fzzlq3a107dqqp25ay";
-    };
-    packageRequires = [ async ];
-    meta = { license = gpl3Plus; };
-  };
-
-  hi2 = melpaBuild rec {
-    pname   = "hi2";
-    version = "1.0";
-    src = fetchFromGitHub {
-      owner  = "nilcons";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1s08sgbh5v59lqskd0s1dscs6dy7z5mkqqkabs3gd35agbfvbmlf";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  ibuffer-vc = melpaBuild rec {
-    pname   = "ibuffer-vc";
-    version = "0.10";
-    src = fetchFromGitHub {
-      owner  = "purcell";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0bqdi5w120256g74k0j4jj81x804x1gcg4dxa74w3mb6fl5xlvs8";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  ido-ubiquitous = melpaBuild rec {
-    pname   = "ido-ubiquitous";
-    version = "2.17";
-    src = fetchFromGitHub {
-      owner  = "DarwinAwardWinner";
-      repo   = pname;
-      rev    = "323e4cddc05d5a4546c1b64132b2b1e9f8896452";
-      sha256 = "0wdjz3cqzrxhrk68g5gyvc9j2rb6f4yw00xbjgw9ldwlhmkwy5ja";
-    };
-    meta = {
-      description = "Does what you expected ido-everywhere to do in Emacs";
-      homepage = https://github.com/DarwinAwardWinner/ido-ubiquitous/;
-      license = gpl3Plus;
-    };
-  };
-
-  idris-mode = melpaBuild rec {
-    pname   = "idris-mode";
-    version = "0.9.15";
-    src = fetchFromGitHub {
-      owner  = "idris-hackers";
-      repo   = "idris-mode";
-      rev    = version;
-      sha256 = "00pkgk1zxan89i8alsa2dpa9ls7imqk5zb1kbjwzrlbr0gk4smdb";
-    };
-    packageRequires = [ flycheck ];
-    meta = { license = gpl3Plus; };
-  };
-
-  lcs = melpaBuild rec {
-    pname   = "lcs";
-    version = "1.5";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = "circe";
-      rev    = "v${version}";
-      sha256 = "08dsv1dzgb9jx076ia7xbpyjpaxn1w87h6rzlb349spaydq7ih24";
-    };
-    fileSpecs = [ "lisp/lcs*.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  log4e = melpaBuild rec {
-    pname = "log4e";
-    version = "0.3.0";
-    src = fetchFromGitHub {
-      owner = "aki2o";
-      repo  = pname;
-      rev   = "v${version}";
-      sha256 = "1l28n7a0v2zkknc70i1wn6qb5i21dkhfizzk8wcj28v44cgzk022";
-    };
-    meta = { license = gpl2Plus; };
-  };
-
-  lui = melpaBuild rec {
-    pname   = "lui";
-    version = "1.5";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = "circe";
-      rev    = "v${version}";
-      sha256 = "08dsv1dzgb9jx076ia7xbpyjpaxn1w87h6rzlb349spaydq7ih24";
-    };
-    packageRequires = [ tracking ];
-    fileSpecs = [ "lisp/lui*.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  magit = melpaBuild rec {
-    pname   = "magit";
-    version = "1.4.0";
-    src = fetchFromGitHub {
-      owner  = "magit";
-      repo   = "magit";
-      rev    = version;
-      sha256 = "0x8bvfw47bfpzsv9yr98aays4idbbwvnkp0pag1q78gcn9h2k9vi";
-    };
-    packageRequires = [ git-commit-mode git-rebase-mode ];
-    meta = { license = gpl3Plus; };
-  };
-
-  markdown-mode = melpaBuild rec {
-    pname   = "markdown-mode";
-    version = "2.0";
-    src = fetchFromGitHub {
-      owner  = "defunkt";
-      repo   = pname;
-      rev    = "v${version}";
-      sha256 = "1l2w0j9xl8pipz61426s79jq2yns42vjvysc6yjc29kbsnhalj29";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  monokai-theme = melpaBuild rec {
-    pname   = "monokai-theme";
-    version = "1.0.0";
-    src = fetchFromGitHub {
-      owner  = "oneKelvinSmith";
-      repo   = "monokai-emacs";
-      rev    = "v${version}";
-      sha256 = "02w7k4s4698p4adjy4a36na28sb1s2zw4xsjs7p2hv9iiw9kmyvz";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  nyan-mode = callPackage ../applications/editors/emacs-modes/nyan-mode {};
-
-  org-plus-contrib = melpaBuild rec {
-    pname   = "org-plus-contrib";
-    version = "20150406";
-    src = fetchurl {
-      url    = "http://orgmode.org/elpa/${pname}-${version}.tar";
-      sha256 = "1ny2myg4rm75ab2gl5rqrwy7h53q0vv18df8gk3zv13kljj76c6i";
-    };
-    buildPhase = ''
-      cp $src ${pname}-${version}.tar
-    '';
-    meta = { license = gpl3Plus; };
-  };
-
-  org-trello = melpaBuild rec {
-    pname = "org-trello";
-    version = "0.6.9.3";
-    src = fetchFromGitHub {
-      owner = "org-trello";
-      repo = pname;
-      rev = "f1e1401a373dd492eee49fb131b1cd66b3a9ac37";
-      sha256 = "003gdh8rgdl3k8h20wgbciqyacyqr64w1wfdqvwm9qdz414q5yj3";
-    };
-    packageRequires = [ request-deferred deferred dash s ];
-    files = [ "org-trello-*.el" ];
-    meta = {
-      description = "Org minor mode - 2-way sync org & trello";
-      longDescription = ''
-        Org-trello is an emacs minor mode that extends org-mode with
-        Trello abilities.
-      '';
-      homepage = https://org-trello.github.io;
-      license = gpl3Plus;
-    };
-  };
-
-  pkg-info = melpaBuild rec {
-    pname   = "pkg-info";
-    version = "20140610";
-    src = fetchFromGitHub {
-      owner  = "lunaryorn";
-      repo   = "${pname}.el";
-      rev    = "475cdeb0b8d44f9854e506c429eeb445787014ec";
-      sha256 = "0x4nz54f2shgcw3gx66d265vxwdpdirn64gzii8dpxhsi7v86n0p";
-    };
-    packageRequires = [ epl ];
-    meta = { license = gpl3Plus; };
-  };
-
-  popup = melpaBuild rec {
-    pname   = "popup";
-    version = "0.5.0";
-    src = fetchFromGitHub {
-      owner  = "auto-complete";
-      repo   = "${pname}-el";
-      rev    = "v${version}";
-      sha256 = "0836ayyz1syvd9ry97ya06l8mpr88c6xbgb4d98szj6iwbypcj7b";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  projectile = melpaBuild rec {
-    pname   = "projectile";
-    version = "20141020";
-    src = fetchFromGitHub {
-      owner  = "bbatsov";
-      repo   = pname;
-      rev    = "13580d83374e0c17c55b3a680b816dfae407657e";
-      sha256 = "10c28h2g53sg68lwamhak0shdhh26h5xaipipz3n4281sr1fwg58";
-    };
-    packageRequires = [ dash helm s pkg-info epl ];
-    meta = { license = gpl3Plus; };
-  };
+let
+  self = super // defaultOverrides self super // overrides self super;
 
-  rainbow-delimiters = melpaBuild rec {
-    pname = "rainbow-delimiters";
-    version = "2.1.1";
-    src = fetchFromGitHub {
-      owner = "Fanael";
-      repo = pname;
-      rev = version;
-      sha256 = "0gxc8j5a14bc9mp43cbcz41ipc0z1yvmypg52dnl8hadirry20gd";
-    };
-    meta = {
-      description = "Highlight delimiters with colors according to their depth";
-      license = gpl3Plus;
-    };
-  };
-
-  request = melpaBuild rec {
-    pname = "request";
-    version = "0.2.0";
-
-    src = fetchFromGitHub {
-      owner = "tkf";
-      repo = "emacs-${pname}";
-      rev = "adf7de452f9914406bfb693541f1d280093c4efd";
-      sha256 = "0dja4g43zfjbxqvz2cgivgq5sfm6fz1563qgrp4yxknl7bdggb92";
-    };
-
-    meta = with stdenv.lib; {
-      description = "Easy HTTP request for Emacs Lisp";
-      longDescription = ''
-        Request.el is a HTTP request library with multiple backends. It supports
-        url.el which is shipped with Emacs and curl command line program. User
-        can use curl when s/he has it, as curl is more reliable than url.el.
-        Library author can use request.el to avoid imposing external dependencies
-        such as curl to users while giving richer experience for users who have curl.
-      '';
-      homepage = https://github.com/tkf/emacs-request;
-      license = gpl3Plus;
-    };
-  };
-
-  request-deferred = melpaBuild rec {
-    pname = "request-deferred";
-    version = "0.2.0";
-
-    src = fetchFromGitHub {
-      owner = "tkf";
-      repo = "emacs-request";
-      rev = "adf7de452f9914406bfb693541f1d280093c4efd";
-      sha256 = "0dja4g43zfjbxqvz2cgivgq5sfm6fz1563qgrp4yxknl7bdggb92";
-    };
-
-    packageRequires = [ request deferred ];
-
-    meta = with stdenv.lib; {
-      description = "Easy HTTP request for Emacs Lisp";
-      longDescription = ''
-        Request.el is a HTTP request library with multiple backends. It supports
-        url.el which is shipped with Emacs and curl command line program. User
-        can use curl when s/he has it, as curl is more reliable than url.el.
-        Library author can use request.el to avoid imposing external dependencies
-        such as curl to users while giving richer experience for users who have curl.
-      '';
-      homepage = https://github.com/tkf/emacs-request;
-      license = gpl3Plus;
-    };
-  };
-
-  rich-minority = melpaBuild rec {
-    pname   = "rich-minority";
-    version = "0.1.1";
-    src = fetchFromGitHub {
-      owner  = "Bruce-Connor";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0kvhy4mgs9llihwsb1a9n5a85xzjiyiyawxnz0axy2bvwcxnp20k";
-    };
-    packageRequires = [ dash ];
-    meta = { license = gpl3Plus; };
-  };
-
-  s = melpaBuild rec {
-    pname   = "s";
-    version = "20140910";
-    src = fetchFromGitHub {
-      owner  = "magnars";
-      repo   = "${pname}.el";
-      rev    = "1f85b5112f3f68169ddaa2911fcfa030f979eb4d";
-      sha256 = "9d871ea84f98c51099528a03eddf47218cf70f1431d4c35c19c977d9e73d421f";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  semi = melpaBuild rec {
-    pname = "semi";
-    version = "1.14.7"; # 20150203
-    src = fetchFromGitHub {
-      owner  = "wanderlust";
-      repo   = pname;
-      rev    = "9976269556c5bcc021e4edf1b0e1accd39929528";
-      sha256 = "1g1xg57pz4msd3f998af5gq28qhmvi410faygzspra6y6ygaka68";
-    };
-    packageRequires = [ apel flim ];
-    meta = {
-      description = "MIME library for Emacs";
-      license = gpl3Plus; # probably
-    };
-  };
-
-  shorten = melpaBuild rec {
-    pname   = "shorten";
-    version = "1.5";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = "circe";
-      rev    = "v${version}";
-      sha256 = "08dsv1dzgb9jx076ia7xbpyjpaxn1w87h6rzlb349spaydq7ih24";
-    };
-    fileSpecs = [ "lisp/shorten*.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  smart-mode-line = melpaBuild rec {
-    pname   = "smart-mode-line";
-    version = "2.6";
-    src = fetchFromGitHub {
-      owner  = "Bruce-Connor";
-      repo   = pname;
-      rev    = version;
-      sha256 = "17nav2jbvbd13xzgp29x396mc617n2dh6whjk4wnyvsyv7r0s9f6";
-    };
-    packageRequires = [ dash rich-minority ];
-    meta = { license = gpl3Plus; };
-  };
-
-  smartparens = melpaBuild rec {
-    pname   = "smartparens";
-    version = "1.6.2";
-    src = fetchFromGitHub {
-      owner  = "Fuco1";
-      repo   = pname;
-      rev    = version;
-      sha256 = "16pzd740vd1r3qfmxia2ibiarinm6xpja0mjv3nni5dis5s4r9gc";
-    };
-    packageRequires = [ dash ];
-    meta = { license = gpl3Plus; };
-  };
+  super = { inherit emacs; } // lib.mapAttrs package json;
 
-  smex = melpaBuild rec {
-    pname = "smex";
-    version = "20141210";
-    src = fetchFromGitHub {
-      owner  = "nonsequitur";
-      repo   = pname;
-      rev    = "aff8d4485139ac28f1c7e62912c0d0d480995831";
-      sha256 = "0017f1ji7rxad2n49dhn5g0pmw6lmw80cqk6dynszizj46xpbqfp";
-    };
-    meta = {
-      description = "M-x enhancement for Emacs build on top of Ido";
-      homepage = https://github.com/nonsequitur/smex/;
-      license = emacs.meta.license; # should be "same as Emacs"
-    };
-  };
-
-  structured-haskell-mode = melpaBuild rec {
-    pname = "shm";
-    version = external.structured-haskell-mode.version;
-    src = external.structured-haskell-mode.src;
-    packageRequires = [ haskell-mode ];
-    fileSpecs = [ "elisp/*.el" ];
-
-    meta = {
-      homepage = "https://github.com/chrisdone/structured-haskell-mode";
-      description = "Structured editing Emacs mode for Haskell";
-      license = bsd3;
-      platforms = external.structured-haskell-mode.meta.platforms;
-    };
-  };
-
-  switch-window = melpaBuild rec {
-    pname   = "switch-window";
-    version = "20140919";
-    src = fetchFromGitHub {
-      owner  = "dimitri";
-      repo   = pname;
-      rev    = "3ffbe68e584f811e891f96afa1de15e0d9c1ebb5";
-      sha256 = "09221128a0f55a575ed9addb3a435cfe01ab6bdd0cca5d589ccd37de61ceccbd";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  tracking = melpaBuild rec {
-    pname   = "tracking";
-    version = "1.5";
-    src = fetchFromGitHub {
-      owner  = "jorgenschaefer";
-      repo   = "circe";
-      rev    = "v${version}";
-      sha256 = "08dsv1dzgb9jx076ia7xbpyjpaxn1w87h6rzlb349spaydq7ih24";
-    };
-    packageRequires = [ shorten ];
-    fileSpecs = [ "lisp/tracking*.el" ];
-    meta = { license = gpl3Plus; };
-  };
-
-  tuareg = melpaBuild rec {
-    pname = "tuareg";
-    version = "2.0.9";
-    src = fetchFromGitHub {
-      owner  = "ocaml";
-      repo   = pname;
-      rev    = version;
-      sha256 = "1j2smhqrwy0zydhbyjkpnwzq05fgfa85kc0d9kzwq0mppdndspp4";
-    };
-    packageRequires = [ caml ];
-    meta = { license = gpl3Plus; };
-  };
-
-  undo-tree = melpaBuild rec {
-    pname   = "undo-tree";
-    version = "0.6.4";
-    src = fetchgit {
-      url    = "http://www.dr-qubit.org/git/${pname}.git";
-      rev    = "a3e81b682053a81e082139300ef0a913a7a610a2";
-      sha256 = "1qla7njkb7gx5aj87i8x6ni8jfk1k78ivwfiiws3gpbnyiydpx8y";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  use-package = melpaBuild rec {
-    pname   = "use-package";
-    version = "20150317";
-    src = fetchFromGitHub {
-      owner  = "jwiegley";
-      repo   = pname;
-      rev    = "b836266ddfbc835efdb327ecb389ff9e081d7c55";
-      sha256 = "187wnqqm5g43cg8b6a9rbd9ncqad5fhjb96wjszbinjh1mjxyh7i";
-    };
-    packageRequires = [ bind-key diminish ];
-    files = [ "use-package.el" ];
-    meta = { license = gpl3Plus; };
-  };
+  json = builtins.fromJSON (builtins.readFile path);
 
-  volatile-highlights = melpaBuild rec {
-    pname   = "volatile-highlights";
-    version = "1.11";
-    src = fetchFromGitHub {
-      owner  = "k-talo";
-      repo   = "${pname}.el";
-      rev    = "fb2abc2d4d4051a9a6b7c8de2fe7564161f01f24";
-      sha256 = "1v0chqj5jir4685jd8ahw86g9zdmi6xd05wmzhyw20rbk924fcqf";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  wanderlust = melpaBuild rec {
-    pname = "wanderlust";
-    version = "2.15.9"; # 20150301
-    src = fetchFromGitHub {
-      owner  = pname;
-      repo   = pname;
-      rev    = "13fb4f6519490d4ac7138f3bcf76707654348071";
-      sha256 = "1l48xfcwkm205prspa1rns6lqfizik5gpdwmlfgyb5mabm9x53zn";
-    };
-    packageRequires = [ apel flim semi ];
-    fileSpecs = [
-      "doc/wl.texi" "doc/wl-ja.texi"
-      "elmo/*.el" "wl/*.el"
-      "etc/icons"
-    ];
-    meta = {
-      description = "E-Mail client for Emacs";
-      license = gpl3Plus; # probably
-    };
-  };
+  callPackage = newScope { mkDerivation = melpaBuild; emacs-packages = self; };
 
-  weechat = melpaBuild rec {
-    pname   = "weechat.el";
-    version = "0.2.2";
-    src = fetchFromGitHub {
-      owner  = "the-kenny";
-      repo   = pname;
-      rev    = version;
-      sha256 = "0f90m2s40jish4wjwfpmbgw024r7n2l5b9q9wr6rd3vdcwks3mcl";
-    };
-    postPatch = lib.optionalString (!stdenv.isLinux) ''
-      rm weechat-sauron.el weechat-secrets.el
-    '';
-    packageRequires = [ s ];
-    meta = { license = gpl3Plus; };
+  trivialBuild = callPackage ../build-support/emacs/trivial.nix {
+    inherit emacs stdenv texinfo;
   };
 
-  wgrep = melpaBuild rec {
-    pname   = "wgrep";
-    version = "20141017";
-    src = fetchFromGitHub {
-      owner  = "mhayashi1120";
-      repo   = "Emacs-wgrep";
-      rev    = "7ef26c51feaef8a5ec0929737130ab8ba326983c";
-      sha256 = "075z0glain0dp56d0cp468y5y88wn82ab26aapsrdzq8hmlshwn4";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-  zenburn-theme = melpaBuild rec {
-    pname   = "zenburn-theme";
-    version = "2.2";
-    src = fetchFromGitHub {
-      owner  = "bbatsov";
-      repo   = "zenburn-emacs";
-      rev    = "v${version}";
-      sha256 = "1zspqpwgyv3969irg8p7zj3g4hww4bmnlvx33bvjyvvv5c4mg5wv";
-    };
-    meta = { license = gpl3Plus; };
-  };
-
-
-}; in self
+  melpaBuild = callPackage ../build-support/emacs/melpa.nix {
+    inherit emacs stdenv texinfo;
+  };
+
+  package = pname: pkg:
+    let
+      drv = { mkDerivation, fetchurl, stdenv, emacs-packages }:
+        mkDerivation rec {
+          inherit pname;
+          version = lib.concatStringsSep "." (map toString pkg.ver);
+
+          src =
+            let filename ="${pname}-${version}.${ext}";
+                ext =
+                  if pkg.dist == "single" then "el"
+                  else if pkg.dist == "tar" then "tar"
+                  else throw "${pname}: unknown distribution type ${pkg.dist}";
+                url = { url = "${pkg.archive}/${filename}"; };
+                hash = if pkg.hash == null then {} else { sha256 = pkg.hash; };
+            in fetchurl (url // hash);
+
+          packageRequires =
+            let depNames =
+                  if pkg.deps == null then []
+                  else builtins.attrNames pkg.deps;
+                lookupDep = dep:
+                  if lib.hasAttr dep emacs-packages
+                  then lib.getAttr dep emacs-packages
+                  else throw "${pname}: unknown dependency ${dep}";
+            in map lookupDep depNames;
+
+          meta = {
+            description = pkg.desc;
+            maintainers = with stdenv.lib.maintainers; [ ttuegel ];
+            license = stdenv.lib.licenses.free;
+            broken = if pkg.broken == null then false else pkg.broken;
+          };
+        };
+    in callPackage drv {};
+
+    defaultOverrides = self: super: {
+
+      agda2-mode =
+        let drv = { mkDerivation, Agda }:
+              mkDerivation {
+                pname = "agda-mode";
+                version = Agda.version;
+                phases = [ "buildPhase" "installPhase" ];
+                # already byte-compiled by Agda builder
+                buildPhase = ''
+                  agda=$(${Agda}/bin/agda-mode locate)
+                  cp $(dirname $agda)/*.el* . # */
+                '';
+                meta = {
+                  description = "Agda2-mode for Emacs extracted from Agda package";
+                  longDescription = ''
+                    Wrapper packages that liberates init.el from `agda-mode locate` magic.
+                    Simply add this to user profile or systemPackages and do `(require 'agda2)` in init.el.
+                  '';
+                  homepage = Agda.meta.homepage;
+                  license = Agda.meta.license;
+                };
+              };
+        in callPackage drv {
+          inherit (pkgs.haskellngPackages) Agda;
+          mkDerivation = trivialBuild;
+        };
+
+      bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
+
+      bbdb3 = callPackage ../applications/editors/emacs-modes/bbdb/3.nix {};
+
+      cask = callPackage ../applications/editors/emacs-modes/cask { };
+
+      cedet = callPackage ../applications/editors/emacs-modes/cedet { };
+
+      coffee = callPackage ../applications/editors/emacs-modes/coffee { };
+
+      cryptol = callPackage ../applications/editors/emacs-modes/cryptol { };
+
+      cua = callPackage ../applications/editors/emacs-modes/cua { };
+
+      d = callPackage ../applications/editors/emacs-modes/d { };
+
+      darcsum = callPackage ../applications/editors/emacs-modes/darcsum { };
+
+      emacs-clang-complete-async = callPackage ../applications/editors/emacs-modes/emacs-clang-complete-async { };
+
+      emacs-session-management = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
+
+      emacs-w3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
+
+      emms = callPackage ../applications/editors/emacs-modes/emms { };
+
+      ensime =
+        let drv = { mkDerivation, fetchurl, emacs-packages, unzip }:
+              mkDerivation {
+                pname = "ensime";
+                version = "20140904";
+                src = fetchurl {
+                  url = "https://github.com/ensime/ensime-emacs/archive/d3820a3f362975f6e14b817988ec07bfef2b4dad.zip";
+                  sha256 = "0gwr0r92z2hh2x8g0hpxaar2vvfk1b91cp6v04gaasw0fvl5i7g5";
+                };
+                packageRequires = with emacs-packages;
+                  [ auto-complete dash s scala-mode2 sbt-mode ];
+                buildInputs = [ unzip ];
+              };
+        in callPackage drv {};
+
+      ghc-mod =
+        let drv = { mkDerivation, ghc-mod, stdenv }:
+              mkDerivation rec {
+                pname = "ghc";
+                version = ghc-mod.version;
+                src = ghc-mod.src;
+                propagatedUserEnvPkgs = [ ghc-mod ];
+                fileSpecs = [ "elisp/*.el" ];
+                meta = { license = stdenv.lib.licenses.bsd3; };
+              };
+        in callPackage drv { inherit (pkgs.haskellngPackages) ghc-mod; };
+
+      git-modes =
+        let drv = { mkDerivation, stdenv, fetchFromGitHub }:
+              mkDerivation {
+                pname = "git-modes";
+                version = "1.1.0";
+                src = fetchFromGitHub {
+                  owner = "magit";
+                  repo = "git-modes";
+                  rev = "1.1.0";
+                  sha256 = "1vxarvprv990cf72d5sjmin51xp6pjc4ishxci33fbgn8ajc40dx";
+                };
+                meta = {
+                  homepage = "https://github.com/magit/git-modes";
+                  description = "Emacs modes for various Git-related files";
+                  license = stdenv.lib.licenses.gpl3Plus;
+                  maintainers = with stdenv.lib.maintainers; [ simons ];
+                };
+              };
+        in callPackage drv {};
+
+      goto-chg =
+        let drv = { mkDerivation, fetchurl, stdenv }:
+              mkDerivation {
+                pname = "goto-chg";
+                version = "1.6";
+                src = fetchurl {
+                  url = "http://www.emacswiki.org/emacs/download/goto-chg.el";
+                  sha256 = "078d6p4br5vips7b9x4v6cy0wxf6m5ij9gpqd4g33bryn22gnpij";
+                };
+                meta = {
+                  description = "Goto last change";
+                  maintainers = with stdenv.lib.maintainers; [ ttuegel ];
+                  license = stdenv.lib.licenses.gpl2Plus;
+                };
+              };
+        in callPackage drv {};
+
+      graphviz-dot-mode =
+        let drv = { mkDerivation, fetchurl }:
+              mkDerivation rec {
+                pname = "graphviz-dot-mode";
+                version = "0.3.3";
+                src = fetchurl {
+                  url = "http://www.graphviz.org/Misc/graphviz-dot-mode.el";
+                  sha256 = "6465c18cfaa519a063cf664207613f70b0a17ac5eabcfaa949b3c4c289842953";
+                };
+                meta = {
+                  homepage = "http://www.graphviz.org/";
+                  description = "An emacs mode for the DOT Language, used by graphviz";
+                };
+              };
+        in callPackage drv {};
+
+      hol_light-mode = callPackage ../applications/editors/emacs-modes/hol_light { };
+
+      hsc3-mode =
+        let drv = { mkDerivation, hsc3, stdenv }:
+              mkDerivation {
+                pname = "hsc3-mode";
+                version = hsc3.version;
+                src = hsc3.src;
+                phases = ["unpackPhase" "installPhase"];
+                installPhase = ''
+                  mkdir -p "$out/share/emacs/site-lisp"
+                  cp "emacs/hsc3.el" "$out/share/emacs/site-lisp"
+                '';
+                meta = {
+                  homepage = http://rd.slavepianos.org/?t=hsc3;
+                  description = "hsc3 mode package for Emacs";
+                  platforms = stdenv.lib.platforms.unix;
+                };
+                fileSpecs = [ "emacs/*.el" ];
+              };
+        in callPackage drv {
+          inherit (pkgs.haskellngPackages) hsc3;
+          mkDerivation = trivialBuild;
+        };
+
+      icicles = callPackage ../applications/editors/emacs-modes/icicles { };
+
+      jade =
+        let drv = { mkDerivation, fetchFromGitHub, emacs-packages, stdenv }:
+              mkDerivation {
+                pname = "jade-mode";
+                version = "20120802";
+                src = fetchFromGitHub {
+                  owner = "brianc";
+                  repo = "jade-mode";
+                  rev = "275ab149edb0f6bcfae6ac17ba456f3351191604";
+                  sha256 = "3cd2bebcd66e59d60b8e5e538e65a8ffdfc9a53b86443090a284e8329d7cb09b";
+                };
+                packageRequires = with emacs-packages; [ sws-mode ];
+                meta = {
+                  description = "Emacs major mode for jade and stylus";
+                  homepage = https://github.com/brianc/jade-mode;
+                  license = stdenv.lib.licenses.gpl2Plus;
+                  platforms = stdenv.lib.platforms.all;
+                };
+              };
+        in callPackage drv {};
+
+      jdee = callPackage ../applications/editors/emacs-modes/jdee {
+        inherit emacs;
+        inherit (self) cedet;
+      };
+
+      maude-mode = callPackage ../applications/editors/emacs-modes/maude { };
+
+      notmuch = pkgs.lowPrio (pkgs.notmuch.override { inherit emacs; });
+
+      ocaml-mode = callPackage ../applications/editors/emacs-modes/ocaml { };
+
+      org = pkgs.hiPrio super.org;
+
+      prolog-mode = callPackage ../applications/editors/emacs-modes/prolog { };
+
+      proofgeneral_4_2 = callPackage ../applications/editors/emacs-modes/proofgeneral/4.2.nix {
+        texinfo = pkgs.texinfo4 ;
+        texLive = pkgs.texLiveAggregationFun {
+          paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
+        };
+      };
+
+      proofgeneral_4_3_pre = callPackage ../applications/editors/emacs-modes/proofgeneral/4.3pre.nix {
+        texinfo = pkgs.texinfo4 ;
+        texLive = pkgs.texLiveAggregationFun {
+          paths = [ pkgs.texLive pkgs.texLiveCMSuper ];
+        };
+      };
+
+      proofgeneral = self.proofgeneral_4_2;
+
+      remember = callPackage ../applications/editors/emacs-modes/remember {
+        inherit (self) bbdb;
+      };
+
+      sbt-mode =
+        let drv = { mkDerivation, emacs-packages, unzip, fetchurl }:
+              mkDerivation {
+                pname = "sbt-mode";
+                version = "20140605";
+                src = fetchurl {
+                  url = "https://github.com/hvesalai/sbt-mode/archive/676f22d9658989de401d299ed0250db9b911574d.zip";
+                  sha256 = "0b8qrr3yp48ggl757d3a6bz633mbf4zxqpcwsh47b1ckiwa3nb2h";
+                };
+                packageRequires = with emacs-packages; [ scala-mode2 ];
+                buildInputs = [ unzip ];
+                meta = {
+                  homepage = "https://github.com/hvesalai/scala-mode2";
+                  description = "An Emacs mode for editing Scala code";
+                  license = "permissive";
+                };
+              };
+        in callPackage drv {};
+
+      stratego = callPackage ../applications/editors/emacs-modes/stratego { };
+
+      structured-haskell-mode =
+        let drv = { mkDerivation, emacs-packages, structured-haskell-mode, stdenv }:
+              melpaBuild rec {
+                pname = "shm";
+                version = structured-haskell-mode.version;
+                src = structured-haskell-mode.src;
+                packageRequires = with emacs-packages; [ haskell-mode ];
+                fileSpecs = [ "elisp/*.el" ];
+
+                meta = {
+                  homepage = "https://github.com/chrisdone/structured-haskell-mode";
+                  description = "Structured editing Emacs mode for Haskell";
+                  license = stdenv.lib.licenses.bsd3;
+                  platforms = structured-haskell-mode.meta.platforms;
+                };
+              };
+        in callPackage drv {
+          inherit (pkgs.haskellngPackages) structured-haskell-mode;
+        };
+
+      sunrise-commander =
+        let drv = { mkDerivation, fetchFromGitHub, stdenv }:
+              mkDerivation {
+                pname = "sunrise-commander";
+                version = "6.18.435";
+                src = fetchFromGitHub {
+                  owner = "escherdragon";
+                  repo = "sunrise-commander";
+                  rev = "7a44ca7abd9fe79f87934c78d00dc2a91419a4f1";
+                  sha256 = "2909beccc9daaa79e70876ac6547088c2459b624c364dda1886fe4d7adc7708b";
+                };
+                meta = {
+                  description = "Two-pane file manager for Emacs based on Dired and inspired by MC";
+                  homepage = http://www.emacswiki.org/emacs/Sunrise_Commander;
+                  license = stdenv.lib.licenses.gpl3Plus;
+
+                  platforms = stdenv.lib.platforms.all;
+                };
+              };
+        in callPackage drv {};
+  };
+
+in self
