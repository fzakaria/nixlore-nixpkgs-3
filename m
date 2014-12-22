From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add optional backends to matplotlib.
Date: Mon, 22 Dec 2014 17:10:38 +0000
Message-ID: <5437.patch.d244d17af948@nixpkgs.nixlore.dev>
In-Reply-To: <5437@nixpkgs.nixlore.dev>
References: <5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5437/commits/d244d17af9485300ebfadcff46b649685941f9b4
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matplotlib/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 25 ++--------
 2 files changed, 52 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/matplotlib/default.nix

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
new file mode 100644
index 000000000000..f08301c70817
--- /dev/null
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchurl, python, buildPythonPackage
+, which, dateutil, nose, numpy, pyparsing, tornado
+, freetype, libpng, pkgconfig, mock, pytz
+, enableGhostscript ? false, ghostscript ? null
+, enableCairo ? false, pycairo ? null
+, enableGtk2 ? false, pygtk ? null
+, enableGtk3 ? false, pygobject3 ? null, gtk3 ? null
+, enableQt4 ? false, pyqt4 ? null
+, enableQt5 ? false, pyqt5 ? null
+, enableWxWidgets ? false, wxPython ? null }:
+
+assert enableGhostscript -> ghostscript != null;
+assert enableCairo -> pycairo != null;
+assert enableGtk2 -> pygtk != null;
+assert enableGtk3 -> pygobject3 != null && gtk3 != null;
+assert enableQt4 -> pyqt4 != null;
+assert enableQt5 -> pyqt5 != null;
+assert enableWxWidgets -> wxPython != null;
+
+buildPythonPackage rec {
+  name = "matplotlib-1.4.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/matplotlib/${name}.tar.gz";
+    sha256 = "0m6v9nwdldlwk22gcd339zg6mny5m301fxgks7z8sb8m9wawg8qp";
+  };
+
+  buildInputs = [ python which stdenv ]
+    ++ stdenv.lib.optional enableGhostscript ghostscript
+    ++ stdenv.lib.optional enableGtk3 gtk3;
+
+  propagatedBuildInputs =
+    [ dateutil nose numpy pyparsing tornado freetype
+      libpng pkgconfig mock pytz
+    ]
+    ++ stdenv.lib.optional enableCairo pycairo
+    ++ stdenv.lib.optional enableGtk2 pygtk
+    ++ stdenv.lib.optional enableGtk3 pygobject3
+    ++ stdenv.lib.optional enableQt4 pyqt4
+    ++ stdenv.lib.optional enableQt5 pyqt5
+    ++ stdenv.lib.optional enableWxWidgets wxPython;
+
+  meta = with stdenv.lib; {
+    description = "python plotting library, making publication quality plots";
+    homepage    = "http://matplotlib.sourceforge.net/";
+    maintainers = with maintainers; [ lovek323 ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f77b5065b63d..f0e7ef8ed9ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5266,28 +5266,9 @@ let
   };
 
 
-  matplotlib = buildPythonPackage rec {
-    name = "matplotlib-1.4.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://sourceforge/matplotlib/${name}.tar.gz";
-      sha256 = "0m6v9nwdldlwk22gcd339zg6mny5m301fxgks7z8sb8m9wawg8qp";
-    };
-
-    buildInputs = with self; [ python pkgs.which pkgs.ghostscript ] ++
-        (if stdenv.isDarwin then [ pkgs.clangStdenv ] else [ pkgs.stdenv ]);
-
-    propagatedBuildInputs = with self;
-      [ dateutil nose numpy pyparsing tornado pkgs.freetype pkgs.libpng pkgs.pkgconfig
-        mock pytz
-      ];
-
-    meta = with stdenv.lib; {
-      description = "python plotting library, making publication quality plots";
-      homepage    = "http://matplotlib.sourceforge.net/";
-      maintainers = with maintainers; [ lovek323 ];
-      platforms   = platforms.unix;
-    };
+  matplotlib = callPackage ../development/python-modules/matplotlib/default.nix {
+    stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
+    enableGhostscript = true;
   };
 
 
