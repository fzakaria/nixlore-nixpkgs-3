From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] natron: Remove capital (formerly Natron)
Date: Sun, 13 Sep 2015 22:47:39 +0000
Message-ID: <9846.patch.4e5d4458f59e@nixpkgs.nixlore.dev>
In-Reply-To: <9846@nixpkgs.nixlore.dev>
References: <9846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9846/commits/4e5d4458f59e6127b3a5806711ce8c2d14c0056c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/Natron/default.nix | 94 ----------------------
 pkgs/applications/video/natron/default.nix | 94 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +-
 3 files changed, 95 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/applications/video/Natron/default.nix
 create mode 100644 pkgs/applications/video/natron/default.nix

diff --git a/pkgs/applications/video/Natron/default.nix b/pkgs/applications/video/Natron/default.nix
deleted file mode 100644
index 0d624015bcbd..000000000000
--- a/pkgs/applications/video/Natron/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ stdenv, fetchgit, fetchurl, qt4, pkgconfig, expat, cairo, boost, glew,
-  openexr, ffmpeg, opencolorio, openimageio }:
-
-let
-  version = "1.2.1";
-  CImg = fetchurl {
-    url = https://raw.githubusercontent.com/dtschump/CImg/d89fbcf399b3663ce3ebac2ee387642fd64014b6/CImg.h;
-    sha256 = "065sbx8dkywkrimc0l0vpq7dy7m9y6jlaq84x5ngys661j2nnslv";
-  };
-  plugins = {
-    misc = fetchgit {
-      url = https://github.com/devernay/openfx-misc.git;
-      rev = "refs/tags/${version}";
-      sha256 = "0zbwyxblkcyyyj45szhr2vhrbjwlpgcxm24pvp5048ns5rwxwbbh";
-      deepClone = true;
-    };
-    io = fetchgit {
-      url = https://github.com/MrKepzie/openfx-io.git;
-      rev = "refs/tags/${version}";
-      sha256 = "1krndh8yp8lxns28425sivfa6svwac1lfgdlhz2ki0i4kqw2vzh7";
-      deepClone = true;
-    };
-  };
-in
-stdenv.mkDerivation {
-  inherit version;
-  name = "Natron-${version}";
-  src = fetchgit {
-    url = https://github.com/MrKepzie/Natron.git;
-    rev = "refs/tags/${version}";
-    sha256 = "10p3lnw986diqjdfc4b5zlinm74sp0xa1akypwngjknqs79pap6b";
-    deepClone = true;
-  };
-
-  buildInputs = [
-    qt4 pkgconfig expat cairo boost glew openexr ffmpeg opencolorio openimageio
-  ];
-
-  prePatch = ''
-    mkdir plugins
-
-    cp -r ${plugins.misc} plugins/openfx-misc
-    chmod -R u+w plugins/openfx-misc
-    cp ${CImg} plugins/openfx-misc/CImg/CImg.h
-
-    cp -r ${plugins.io} plugins/openfx-io
-    chmod -R u+w plugins/openfx-io
-  '';
-
-  configurePhase = ''
-    # From INSTALL_LINUX.md
-    cat > config.pri << EOF
-    boost: LIBS += -lboost_serialization
-    expat: LIBS += -lexpat
-    expat: PKGCONFIG -= expat
-    EOF
-
-    qmake
-  '';
-
-  buildPhase = ''
-    make
-    # TODO: It might be better have separate outputs and symlink the paths.
-    make -C plugins/openfx-misc
-    make -C plugins/openfx-io
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp App/Natron $out/bin/
-
-    mkdir -p $out/share
-    cp -r Gui/Resources/OpenColorIO-Configs $out/share/
-
-    mkdir -p $out/Plugins
-
-    cp -r plugins/openfx-misc/CImg/*/CImg.ofx.bundle $out/Plugins/
-    cp -r plugins/openfx-misc/Misc/*/Misc.ofx.bundle $out/Plugins/
-
-    cp -r plugins/openfx-io/IO/*/IO.ofx.bundle $out/Plugins/
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Node-graph based, open-source compositing software";
-    longDescription = ''
-      Node-graph based, open-source compositing software. Similar in
-      functionalities to Adobe After Effects and Nuke by The Foundry.
-    '';
-    homepage = https://natron.inria.fr/;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = [ maintainers.puffnfresh ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
new file mode 100644
index 000000000000..a5bba3f0a566
--- /dev/null
+++ b/pkgs/applications/video/natron/default.nix
@@ -0,0 +1,94 @@
+{ stdenv, fetchgit, fetchurl, qt4, pkgconfig, expat, cairo, boost, glew,
+  openexr, ffmpeg, opencolorio, openimageio }:
+
+let
+  version = "1.2.1";
+  CImg = fetchurl {
+    url = https://raw.githubusercontent.com/dtschump/CImg/d89fbcf399b3663ce3ebac2ee387642fd64014b6/CImg.h;
+    sha256 = "065sbx8dkywkrimc0l0vpq7dy7m9y6jlaq84x5ngys661j2nnslv";
+  };
+  plugins = {
+    misc = fetchgit {
+      url = https://github.com/devernay/openfx-misc.git;
+      rev = "refs/tags/${version}";
+      sha256 = "0zbwyxblkcyyyj45szhr2vhrbjwlpgcxm24pvp5048ns5rwxwbbh";
+      deepClone = true;
+    };
+    io = fetchgit {
+      url = https://github.com/MrKepzie/openfx-io.git;
+      rev = "refs/tags/${version}";
+      sha256 = "1krndh8yp8lxns28425sivfa6svwac1lfgdlhz2ki0i4kqw2vzh7";
+      deepClone = true;
+    };
+  };
+in
+stdenv.mkDerivation {
+  inherit version;
+  name = "natron-${version}";
+  src = fetchgit {
+    url = https://github.com/MrKepzie/Natron.git;
+    rev = "refs/tags/${version}";
+    sha256 = "10p3lnw986diqjdfc4b5zlinm74sp0xa1akypwngjknqs79pap6b";
+    deepClone = true;
+  };
+
+  buildInputs = [
+    qt4 pkgconfig expat cairo boost glew openexr ffmpeg opencolorio openimageio
+  ];
+
+  prePatch = ''
+    mkdir plugins
+
+    cp -r ${plugins.misc} plugins/openfx-misc
+    chmod -R u+w plugins/openfx-misc
+    cp ${CImg} plugins/openfx-misc/CImg/CImg.h
+
+    cp -r ${plugins.io} plugins/openfx-io
+    chmod -R u+w plugins/openfx-io
+  '';
+
+  configurePhase = ''
+    # From INSTALL_LINUX.md
+    cat > config.pri << EOF
+    boost: LIBS += -lboost_serialization
+    expat: LIBS += -lexpat
+    expat: PKGCONFIG -= expat
+    EOF
+
+    qmake
+  '';
+
+  buildPhase = ''
+    make
+    # TODO: It might be better have separate outputs and symlink the paths.
+    make -C plugins/openfx-misc
+    make -C plugins/openfx-io
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp App/Natron $out/bin/
+
+    mkdir -p $out/share
+    cp -r Gui/Resources/OpenColorIO-Configs $out/share/
+
+    mkdir -p $out/Plugins
+
+    cp -r plugins/openfx-misc/CImg/*/CImg.ofx.bundle $out/Plugins/
+    cp -r plugins/openfx-misc/Misc/*/Misc.ofx.bundle $out/Plugins/
+
+    cp -r plugins/openfx-io/IO/*/IO.ofx.bundle $out/Plugins/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Node-graph based, open-source compositing software";
+    longDescription = ''
+      Node-graph based, open-source compositing software. Similar in
+      functionalities to Adobe After Effects and Nuke by The Foundry.
+    '';
+    homepage = https://natron.inria.fr/;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ maintainers.puffnfresh ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d4dc3963361..d01b3487113b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12294,7 +12294,7 @@ let
 
   mutt-kz = callPackage ../applications/networking/mailreaders/mutt-kz { };
 
-  natron = callPackage ../applications/video/Natron { };
+  natron = callPackage ../applications/video/natron { };
 
   notion = callPackage ../applications/window-managers/notion { };
 
