From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inkscape1: init at 1.0-rc1
Date: Mon, 12 Nov 2018 21:49:18 +0000
Message-ID: <50286.patch.9dca10a87dc4@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286/commits/9dca10a87dc416d869630ad2f0bcb513a5f20987
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://inkscape.org/news/2019/09/08/inkscape-10-beta1-available-testing/
---
 pkgs/applications/graphics/inkscape/1.0.nix   | 157 ++++++++++++++++++
 .../graphics/inkscape/fix-paths.patch         |  17 ++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 176 insertions(+)
 create mode 100644 pkgs/applications/graphics/inkscape/1.0.nix
 create mode 100644 pkgs/applications/graphics/inkscape/fix-paths.patch

diff --git a/pkgs/applications/graphics/inkscape/1.0.nix b/pkgs/applications/graphics/inkscape/1.0.nix
new file mode 100644
index 000000000000..7c0fc537bddb
--- /dev/null
+++ b/pkgs/applications/graphics/inkscape/1.0.nix
@@ -0,0 +1,157 @@
+{ stdenv
+, fetchFromGitLab
+, substituteAll
+, boehmgc
+, boost
+, cmake
+, double-conversion
+, gdl
+, gettext
+, glib
+, glib-networking
+, glibmm
+, gsl
+, gtkspell3
+, gtkmm3
+, harfbuzz
+, hicolor-icon-theme
+, imagemagick
+, lcms2
+, libcdr
+, libexif
+, libpng
+, librevenge
+, librsvg
+, libsigcxx
+, libsoup
+, libvisio
+, libwpg
+, libXft
+, libxml2
+, libxslt
+, ninja
+, perlPackages
+, pkg-config
+, poppler
+, popt
+, potrace
+, python3
+, wrapGAppsHook
+, zlib
+}:
+let
+  python3Env = python3.withPackages
+    (ps: with ps; [
+      numpy
+      lxml
+      scour
+    ]);
+
+  extensions = fetchFromGitLab {
+    owner = "inkscape";
+    repo = "extensions";
+    rev = "cc4bedea16a964d91596cae5808664b13a2535c9";
+    sha256 = "RlY3nAm0IYxTWWmCMXvqxQnIbkv3V7xyBJ5z0vXqPrI=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "inkscape";
+  version = "1.0-rc1";
+
+  src = fetchFromGitLab {
+    owner = "inkscape";
+    repo = "inkscape";
+    rev = stdenv.lib.toUpper (stdenv.lib.replaceStrings [ "-" "." ] [ "_" "_" ] "${pname}-${version}");
+    sha256 = "m83hz0NJhYYA+hHDkkbWrlrp/kF4/+m45acw3ZYIm5w=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      # Python is used at run-time to execute scripts, e.g., those from
+      # the "Effects" menu.
+      python = "${python3Env}/bin/python";
+    })
+  ];
+
+  # Inkscape hits the ARGMAX when linking on macOS. It appears to be
+  # CMake’s ARGMAX check doesn’t offer enough padding for NIX_LDFLAGS.
+  # Setting strictDeps it avoids duplicating some dependencies so it
+  # will leave us under ARGMAX.
+  strictDeps = true;
+
+  postPatch = ''
+    cp -r ${extensions}/* share/extensions
+
+    patchShebangs \
+      man/fix-roff-punct \
+      share/templates/create_defaults.pl
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+    wrapGAppsHook
+    python3Env
+    gettext
+  ] ++ (with perlPackages; [
+    perl
+    XMLParser
+  ]);
+
+  buildInputs = [
+    boehmgc
+    boost
+    double-conversion
+    gdl
+    glib
+    glib-networking
+    glibmm
+    gsl
+    gtkspell3
+    gtkmm3
+    harfbuzz
+    hicolor-icon-theme
+    imagemagick
+    lcms2
+    libcdr
+    libexif
+    libpng
+    librevenge
+    librsvg # for loading icons
+    libsigcxx
+    libsoup
+    libvisio
+    libwpg
+    libXft
+    libxml2
+    libxslt
+    perlPackages.perl
+    poppler
+    popt
+    potrace
+    python3Env
+    zlib
+  ];
+
+  # Make sure PyXML modules can be found at run-time.
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change $out/lib/libinkscape_base.dylib $out/lib/inkscape/libinkscape_base.dylib $out/bin/inkscape
+    install_name_tool -change $out/lib/libinkscape_base.dylib $out/lib/inkscape/libinkscape_base.dylib $out/bin/inkview
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Vector graphics editor";
+    homepage = https://www.inkscape.org;
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.jtojnar ];
+    platforms = platforms.all;
+    longDescription = ''
+      Inkscape is a feature-rich vector graphics editor that edits
+      files in the W3C SVG (Scalable Vector Graphics) file format.
+
+      If you want to import .eps files install ps2edit.
+    '';
+  };
+}
diff --git a/pkgs/applications/graphics/inkscape/fix-paths.patch b/pkgs/applications/graphics/inkscape/fix-paths.patch
new file mode 100644
index 000000000000..8ac9906258aa
--- /dev/null
+++ b/pkgs/applications/graphics/inkscape/fix-paths.patch
@@ -0,0 +1,17 @@
+diff --git a/src/extension/implementation/script.cpp b/src/extension/implementation/script.cpp
+index b3e4492de..48e509729 100644
+--- a/src/extension/implementation/script.cpp
++++ b/src/extension/implementation/script.cpp
+@@ -77,10 +77,10 @@ Script::interpreter_t const Script::interpreterTab[] = {
+         { "python", "python-interpreter", "pythonw" },
+ #elif defined __APPLE__
+         { "perl",   "perl-interpreter",   "perl"    },
+-        { "python", "python-interpreter", "python3" },
++        { "python", "python-interpreter", "@python@" },
+ #else
+         { "perl",   "perl-interpreter",   "perl"    },
+-        { "python", "python-interpreter", "python"  },
++        { "python", "python-interpreter", "@python@"  },
+ #endif
+         { "ruby",   "ruby-interpreter",   "ruby"    },
+         { "shell",  "shell-interpreter",  "sh"      },
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ac0cfdc5dca..df1c68e05139 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20039,6 +20039,8 @@ in
     lcms = lcms2;
   };
 
+  inkscape1 = callPackage ../applications/graphics/inkscape/1.0.nix { };
+
   inspectrum = libsForQt5.callPackage ../applications/radio/inspectrum { };
 
   ion3 = callPackage ../applications/window-managers/ion-3 {
