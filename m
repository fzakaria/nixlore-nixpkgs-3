From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-manual: init at 2.0.19
Date: Sun, 21 Apr 2019 11:04:52 +0000
Message-ID: <59953.patch.bff7bae791ce@nixpkgs.nixlore.dev>
In-Reply-To: <59953@nixpkgs.nixlore.dev>
References: <59953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59953/commits/bff7bae791ce6319d9d842615e16d02142972497
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/deepin/deepin-manual/default.nix | 69 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/desktops/deepin/deepin-manual/default.nix

diff --git a/pkgs/desktops/deepin/deepin-manual/default.nix b/pkgs/desktops/deepin/deepin-manual/default.nix
new file mode 100644
index 000000000000..1e8e1df1197b
--- /dev/null
+++ b/pkgs/desktops/deepin/deepin-manual/default.nix
@@ -0,0 +1,69 @@
+{ stdenv, fetchFromGitHub, pkgconfig, cmake, qtbase, qttools,
+  qtwebchannel, dtkcore, dtkwidget, qt5integration, qcef, libsass,
+  sqlite, gtk2, deepin }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "deepin-manual";
+  version = "2.0.19";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "09pjvv2c0h4yzvcghv37f5rl47p4dh2bkbpwc63x7gavx3m1m203";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+    cmake
+    qttools
+    deepin.setupHook
+  ];
+
+  buildInputs = [
+    dtkcore
+    dtkwidget
+    gtk2 # ? listed in archlinux
+    libsass
+    qcef
+    qt5integration
+    qtbase
+    qtbase.bin  # ? lib/qt-5.12/plugins/sqldrivers/libqsqlite.so
+    qtwebchannel
+    sqlite # ?
+  ];
+
+  postPatch = ''
+    searchHardCodedPaths
+    echo ----------------------------------
+    patchShebangs .
+    echo ----------------------------------
+    grep -r 'search\.db'
+    echo ----------------------------------
+    grep -ir 'SQLITE'
+    echo ----------------------------------
+  '';
+
+  preBuild = ''
+    echo ==================================
+    grep -r 'search\.db'
+    echo ==================================
+    find -name search.db -ls
+    echo ==================================
+  '';
+
+  postFixup = ''
+    searchHardCodedPaths $out
+  '';
+
+  enableParallelBuilding = false;
+
+  meta = with stdenv.lib; {
+    description = "Deepin user manual";
+    homepage = https://github.com/linuxdeepin/deepin-manual;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 10e25cedc4b3..3771d2adb209 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -20,6 +20,7 @@ let
     deepin-gtk-theme = callPackage ./deepin-gtk-theme { };
     deepin-icon-theme = callPackage ./deepin-icon-theme { };
     deepin-image-viewer = callPackage ./deepin-image-viewer { };
+    deepin-manual = callPackage ./deepin-manual { };
     deepin-menu = callPackage ./deepin-menu { };
     deepin-metacity = callPackage ./deepin-metacity { };
     deepin-movie-reborn = callPackage ./deepin-movie-reborn { };
