From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] WIP: initial packages for LXQt 0.9.0, a light-weight desktop
Date: Mon, 18 May 2015 16:29:59 +0000
Message-ID: <7890.patch.b622beb636e2@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890/commits/b622beb636e2516f5441624ddf894d6e664bf0b7
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/default.nix |  2 +-
 .../services/x11/desktop-managers/lxqt.nix    | 69 +++++++++++++++
 pkgs/desktops/lxqt-0.9/base/libfm-extras.nix  | 33 ++++++++
 pkgs/desktops/lxqt-0.9/base/libfm.nix         | 50 +++++++++++
 pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix | 27 ++++++
 pkgs/desktops/lxqt-0.9/base/liblxqt.nix       | 37 +++++++++
 pkgs/desktops/lxqt-0.9/base/libqtxdg.nix      | 28 +++++++
 pkgs/desktops/lxqt-0.9/base/libsysstat.nix    | 26 ++++++
 pkgs/desktops/lxqt-0.9/base/menu-cache.nix    | 32 +++++++
 pkgs/desktops/lxqt-0.9/core/compton-conf.nix  | 34 ++++++++
 pkgs/desktops/lxqt-0.9/core/lximage-qt.nix    | 41 +++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-about.nix    | 38 +++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-admin.nix    | 39 +++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-config.nix   | 46 ++++++++++
 .../lxqt-0.9/core/lxqt-globalkeys.nix         | 32 +++++++
 .../lxqt-0.9/core/lxqt-notificationd.nix      | 32 +++++++
 .../lxqt-0.9/core/lxqt-openssh-askpass.nix    | 39 +++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix    | 59 +++++++++++++
 .../desktops/lxqt-0.9/core/lxqt-policykit.nix | 40 +++++++++
 .../lxqt-0.9/core/lxqt-powermanagement.nix    | 40 +++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-qtplugin.nix | 42 ++++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-runner.nix   | 39 +++++++++
 pkgs/desktops/lxqt-0.9/core/lxqt-session.nix  | 44 ++++++++++
 pkgs/desktops/lxqt-0.9/core/obconf-qt.nix     | 34 ++++++++
 pkgs/desktops/lxqt-0.9/core/pcmanfm-qt.nix    | 39 +++++++++
 pkgs/desktops/lxqt-0.9/data/lxmenu-data.nix   | 30 +++++++
 pkgs/desktops/lxqt-0.9/data/lxqt-common.nix   | 54 ++++++++++++
 pkgs/desktops/lxqt-0.9/default.nix            | 83 +++++++++++++++++++
 pkgs/desktops/lxqt-0.9/getLxqtRev.sh          |  3 +
 .../desktops/lxqt-0.9/polkit-qt-1/default.nix | 29 +++++++
 pkgs/desktops/lxqt-0.9/todos.md               |  6 ++
 pkgs/desktops/lxqt-0.9/updateRev.sh           | 30 +++++++
 pkgs/top-level/all-packages.nix               |  3 +
 33 files changed, 1179 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/lxqt.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/libfm-extras.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/libfm.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/liblxqt.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/libqtxdg.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/libsysstat.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/base/menu-cache.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/compton-conf.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lximage-qt.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-about.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-admin.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-config.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-globalkeys.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-notificationd.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-openssh-askpass.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-policykit.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-powermanagement.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-qtplugin.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-runner.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/lxqt-session.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/obconf-qt.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/core/pcmanfm-qt.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/data/lxmenu-data.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/data/lxqt-common.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/default.nix
 create mode 100755 pkgs/desktops/lxqt-0.9/getLxqtRev.sh
 create mode 100644 pkgs/desktops/lxqt-0.9/polkit-qt-1/default.nix
 create mode 100644 pkgs/desktops/lxqt-0.9/todos.md
 create mode 100755 pkgs/desktops/lxqt-0.9/updateRev.sh

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 998bcd354c53..d779bbb05f78 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -18,7 +18,7 @@ in
   # determines the default: later modules (if enabled) are preferred.
   # E.g., if KDE is enabled, it supersedes xterm.
   imports = [
-    ./none.nix ./xterm.nix ./xfce.nix ./kde4.nix ./kde5.nix
+    ./none.nix ./xterm.nix ./lxqt.nix ./xfce.nix ./kde4.nix ./kde5.nix
     ./e19.nix ./gnome3.nix ./kodi.nix
   ];
 
diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
new file mode 100644
index 000000000000..731cc697bca7
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  xcfg = config.services.xserver;
+  cfg = xcfg.desktopManager.lxqt;
+
+in
+
+{
+  options = {
+
+    services.xserver.desktopManager.lxqt.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable the lxqt 0.9 desktop manager.";
+    };
+
+  };
+
+
+  config = mkIf (xcfg.enable && cfg.enable) {
+
+    services.xserver.desktopManager.session = singleton
+      { name = "lxqt";
+        start = ''
+          exec ${pkgs.lxqt.lxqt-common}/bin/startlxqt
+        '';
+      };
+
+    environment.systemPackages = [
+      pkgs.kde5.oxygen-icons
+      pkgs.lxqt.lxqt-libfm-extras
+      pkgs.lxqt.menu-cache
+      pkgs.lxqt.lxmenu-data
+      pkgs.lxqt.lxqt-libfm
+      pkgs.lxqt.libqtxdg
+      pkgs.lxqt.liblxqt
+      pkgs.lxqt.liblxqt-mount
+      pkgs.lxqt.libsysstat
+      pkgs.lxqt.lxqt-session
+      pkgs.lxqt.lxqt-qtplugin
+      pkgs.lxqt.lxqt-globalkeys
+      pkgs.lxqt.lxqt-notificationd
+      pkgs.lxqt.lxqt-about
+      pkgs.lxqt.lxqt-common
+      pkgs.lxqt.lxqt-config
+      pkgs.lxqt.lxqt-openssh-askpass
+      pkgs.lxqt.lxqt-panel
+      pkgs.lxqt.lxqt-polkit_qt_1
+      pkgs.lxqt.lxqt-policykit
+      pkgs.lxqt.lxqt-powermanagement
+      pkgs.lxqt.lxqt-runner
+      pkgs.lxqt.lxqt-pcmanfm-qt
+      #pkgs.lxqt.compton-conf
+      pkgs.lxqt.lximage-qt
+    ];
+
+    # Link some extra directories in /run/current-system/software/share
+    environment.pathsToLink =
+      [ "/share/lxqt" "/share/desktop-directories" ];
+
+  };
+
+# TODOs:
+# - [ ] Let user select icon theme, rather than default to oxygen-icons, and then change etc/xdg/lxqt/lxqt.conf appropriately
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/libfm-extras.nix b/pkgs/desktops/lxqt-0.9/base/libfm-extras.nix
new file mode 100644
index 000000000000..7aec6fea7089
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/libfm-extras.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgconfig
+, automake, autoconf, libtool
+, gtk_doc, intltool, glib
+, which
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-libfm-extras";
+  version = "1.2.3";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/libfm.git";
+    rev = "f3442a330bb6aea5d9246e61da5911e75793db7f";
+    sha256 = "349494252401766dd0ada85f148eaa9a021338da4e0e0b21a63458ed73ea2fd9";
+  };
+
+  buildInputs = [ stdenv pkgconfig automake autoconf libtool gtk_doc intltool glib which ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = ''--without-gtk --disable-demo --with-extra-only'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to read freedesktop.org menus";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/libfm.nix b/pkgs/desktops/lxqt-0.9/base/libfm.nix
new file mode 100644
index 000000000000..98c72bd50e59
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/libfm.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchgit, pkgconfig
+, automake, autoconf, libtool
+, gtk_doc, intltool, glib
+, dbus_glib
+, which, file
+, libexif
+, menu-cache
+, vala # optional
+, gtk2
+, pango
+, cairo
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-libfm";
+  version = "1.2.3";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/libfm.git";
+    rev = "f3442a330bb6aea5d9246e61da5911e75793db7f";
+    sha256 = "349494252401766dd0ada85f148eaa9a021338da4e0e0b21a63458ed73ea2fd9";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig automake autoconf libtool gtk_doc intltool glib
+    dbus_glib
+    which file
+    libexif menu-cache
+    vala
+    gtk2
+    pango
+    cairo
+  ];
+
+    #export PKG_CONFIG_PATH=${menu-cache}/lib/pkgconfig
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = ''--without-gtk --disable-demo --enable-udisks'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to read freedesktop.org menus";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix b/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
new file mode 100644
index 000000000000..98088fffcde3
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/liblxqt-mount.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit
+, cmake
+, qt54
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "liblxqt-mount";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "1c8422bd78dfb06b631568b1780ec5f59682cbdc";
+    sha256 = "7214227f9410b33044f15debe4202f87795dd39b27c7fa328c0780c9a79f2a96";
+  };
+
+  buildInputs = [ stdenv cmake qt54.base qt54.tools liblxqt ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to manage removable devices";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/liblxqt.nix b/pkgs/desktops/lxqt-0.9/base/liblxqt.nix
new file mode 100644
index 000000000000..0df5eb5c4af9
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/liblxqt.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchgit
+, cmake
+, qt54
+, kwindowsystem
+, libqtxdg
+}:
+
+stdenv.mkDerivation rec {
+  basename = "liblxqt";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "64d1e6c1076aea2783138e9d5ce4bb30b58c77b4";
+    sha256 = "940e505ba9c7693770224aa16e64bbb805736b946bbaa25e8180528d3681359d";
+  };
+
+  buildInputs = [ stdenv cmake qt54.base qt54.tools qt54.x11extras kwindowsystem libqtxdg ];
+
+  patchPhase = ''
+    sed -i 's|DESTINATION ..TR_INSTALL_DIR.|DESTINATION share/lxqt/translations|' cmake/modules/LXQtTranslateTs.cmake
+    sed -i 's|set(LXQT_SHARE_DIR .*)|set(LXQT_SHARE_DIR "/run/current-system/sw/share/lxqt")|' CMakeLists.txt
+  '';
+
+  preConfigure = ''
+    cmakeFlags="-DLXQT_ETC_XDG_DIR=/run/current-system/sw/etc/xdg"
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Common base library for most lxde-qt components";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/libqtxdg.nix b/pkgs/desktops/lxqt-0.9/base/libqtxdg.nix
new file mode 100644
index 000000000000..50e739f79c0b
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/libqtxdg.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit
+, cmake
+, file # libmagic.so
+, qt54
+, pkgconfig
+}:
+
+stdenv.mkDerivation rec {
+  basename = "libqtxdg";
+  version = "1.2.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "da936792f2376327db2c287348738ede394e7bcc";
+    sha256 = "c676491c655d6af5d250a8855e0d7437ac53505f40640dd7e71bd1c08646b55f";
+  };
+
+  buildInputs = [ stdenv cmake qt54.base file pkgconfig ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library providing freedesktop.org specs implementations for Qt";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/libsysstat.nix b/pkgs/desktops/lxqt-0.9/base/libsysstat.nix
new file mode 100644
index 000000000000..f730334c5263
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/libsysstat.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchgit
+, cmake
+, qt54
+}:
+
+stdenv.mkDerivation rec {
+  basename = "libsysstat";
+  version = "0.3.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "70f70eb97e5b144a63468ea78b6c436bf43cf571";
+    sha256 = "25fb7a51106e3753c24c7dffa7ed6a226385936b76136da928e4cc518cdd7389";
+  };
+
+  buildInputs = [ stdenv cmake qt54.base qt54.tools ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to query system statistics (net status, system resource usage, ...etc)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/base/menu-cache.nix b/pkgs/desktops/lxqt-0.9/base/menu-cache.nix
new file mode 100644
index 000000000000..9f7a2f7aa983
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/base/menu-cache.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, pkgconfig
+, automake, autoconf, libtool
+, gtk_doc
+, glib
+, lxqt-libfm-extras
+}:
+
+stdenv.mkDerivation rec {
+  basename = "menu-cache";
+  version = "1.0.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "1ee5180c51ed5f9ce4ff65d9ddc3eefb6b7e2db0";
+    sha256 = "87b937e20a9af4225b8bb7f07cb1a12b17e3291da00ab63f3ae0f17f53356c3a";
+  };
+
+  buildInputs = [ stdenv pkgconfig automake autoconf libtool gtk_doc glib lxqt-libfm-extras ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to read freedesktop.org menus";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/compton-conf.nix b/pkgs/desktops/lxqt-0.9/core/compton-conf.nix
new file mode 100644
index 000000000000..a525f25f8e17
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/compton-conf.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, libconfig
+}:
+
+stdenv.mkDerivation rec {
+  basename = "compton-conf";
+  version = "0.1.x";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "5a41cd8a5a7bc22198f2f58a4eb9738a8d8dbeed";
+    sha256 = "26dd33cb74da8d2d8d3a1e805d5db54bf3707096ab39f073d15442a36820931d";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools
+    libconfig
+  ];
+
+  preConfigure = ''cmakeFlags="-DUSE_QT5=ON"'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "X composite manager configuration (for compton)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lximage-qt.nix b/pkgs/desktops/lxqt-0.9/core/lximage-qt.nix
new file mode 100644
index 000000000000..4a4c1b7337c0
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lximage-qt.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, libexif
+, libpthreadstubs
+, libXdmcp
+, libXfixes
+, lxqt-libfm
+, lxqt-pcmanfm-qt
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lximage-qt";
+  version = "0.4.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "c50999e7e2db6bb73b26a41bffa3834d75dc36e8";
+    sha256 = "cc14c1ab28b0b2433c4af4268a0834aeb2b1d339ed26c35f3b26cff042a4b4a1";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    libexif libpthreadstubs libXdmcp libXfixes
+    lxqt-libfm lxqt-pcmanfm-qt
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Image viewer";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-about.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-about.nix
new file mode 100644
index 000000000000..d3b102b77195
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-about.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-about";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "dd55813a86080341b6068d788b5efb19c869e8af";
+    sha256 = "f79cfb72698c39d00d265782242e3c2ba96278d767a13d3d19e6e6d47a4abb10";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    liblxqt libqtxdg
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "About dialog for lxde-qt";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-admin.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-admin.nix
new file mode 100644
index 000000000000..bd2c598b0e3b
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-admin.nix
@@ -0,0 +1,39 @@
+# TODO: required liboobs-1, which isn't available
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-admin";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "e1d866a6ac5e61718ca96add6496842bc6ffc619";
+    sha256 = "d76a17381bc22bc9db4b678dee76ac752e228b00893b3353b309ed1b8da68d27";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    liblxqt libqtxdg
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "About dialog for lxde-qt";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-config.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-config.nix
new file mode 100644
index 000000000000..9e9afa61b9cc
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-config.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, libpthreadstubs
+, libXdmcp
+, libxcb
+, libXcursor
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-config";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "f4c15db2d9e9fb130d58ed691a4a6be886d933ef";
+    sha256 = "80b3c357f6ca1328ce5dc6c63039869e38680b96758daa5d1f2f5e0d73f441ad";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    libpthreadstubs libXdmcp libxcb libXcursor
+    liblxqt libqtxdg libxcb
+  ];
+
+  # Need to override /etc/xdg
+  patchPhase = ''
+    substituteInPlace src/CMakeLists.txt --replace /etc/xdg etc/xdg
+  '' + standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "System configuration (control center)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-globalkeys.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-globalkeys.nix
new file mode 100644
index 000000000000..0cc552ccb679
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-globalkeys.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-globalkeys";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "4504880ff4c960a7cf1e971128c415390109feed";
+    sha256 = "a8151a8c3ef37e0c9396b77a75eac29863de681df92c516319173eb5b8e7fd49";
+  };
+
+  buildInputs = [ stdenv cmake qt54.base qt54.tools qt54.x11extras kwindowsystem liblxqt libqtxdg ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Daemon and library for global keyboard shortcuts registration";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-notificationd.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-notificationd.nix
new file mode 100644
index 000000000000..7ac47af5d033
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-notificationd.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-notificationd";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "edf887014a1312aec61a345c298da447c4970d33";
+    sha256 = "5d9d22c33c5b4b8ff660da37314d954170a41eab3258c63a1bec00220a5ed7ac";
+  };
+
+  buildInputs = [ stdenv cmake qt54.base qt54.tools qt54.x11extras kwindowsystem libqtxdg liblxqt ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Notification daemon and library";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-openssh-askpass.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-openssh-askpass.nix
new file mode 100644
index 000000000000..406058002b1e
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-openssh-askpass.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-openssh-askpass";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "d49d5ac0fd52abbdbfecc7c92a8bec4ba4ff47e9";
+    sha256 = "40553281b469196efd961df4b34e0b37df1775526f1d9c473d38688be3d9586c";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    liblxqt libqtxdg
+  ];
+
+  # Need to override the LXQT_TRANSLATIONS_DIR variable from liblxqt
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Tool used with openssh to prompt the user for password";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix
new file mode 100644
index 000000000000..6700b9d57a1b
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-panel.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, libpthreadstubs
+, libXcomposite
+, libXdmcp
+, qt54
+, kguiaddons
+, kwindowsystem
+# lxqt dependencies
+, libqtxdg
+, liblxqt
+, liblxqt-mount
+, lxqt-globalkeys
+, libsysstat
+# optional lxqt dependencies
+, menu-cache
+
+# additional optional dependencies
+, icu
+, alsaLib
+, pulseaudio
+, lm_sensors
+, libstatgrab
+
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-panel";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "703a7aff3d5b7324fe6ef9f32527a24cda35b50f";
+    sha256 = "3222e55a532e06358beea5c754e1f583d8372df0a1e673e7f5a59dbfd0f35068";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    libpthreadstubs libXcomposite libXdmcp
+    qt54.base qt54.tools qt54.x11extras
+    kguiaddons kwindowsystem
+    libqtxdg liblxqt liblxqt-mount lxqt-globalkeys libsysstat
+    menu-cache
+    icu alsaLib pulseaudio lm_sensors libstatgrab
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Desktop panel";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-policykit.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-policykit.nix
new file mode 100644
index 000000000000..b659cc3cb021
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-policykit.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, lxqt-polkit_qt_1
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-policykit";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "2b0e784cf3a71bcee25cafc844ec34306eb17aaf";
+    sha256 = "47ae74e6ab5816ec4ff9d30fa17d2c6394b7808d6617c6e2ccff23f58831204c";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    lxqt-polkit_qt_1
+    libqtxdg liblxqt
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Policykit authentication agent";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-powermanagement.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-powermanagement.nix
new file mode 100644
index 000000000000..4c6cb0761130
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-powermanagement.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, libpthreadstubs, libXdmcp
+, libqtxdg
+, liblxqt
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-powermanagement";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "4bc9f66d12afb4bab72867c64769697aab74bfa4";
+    sha256 = "7988d1260c1863b840a6f85974d716c23dca7ca8c839478e3abfd9e2a2d9042f";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    libpthreadstubs libXdmcp
+    libqtxdg liblxqt
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Daemon use for power management and auto-suspend";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-qtplugin.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-qtplugin.nix
new file mode 100644
index 000000000000..196dd5f7709a
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-qtplugin.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-qtplugin";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "f1a07120b6d74068c5d3a14babbd5d05f44d2750";
+    sha256 = "a8aaca118699ef81573fc13a59d8ba0ea829b544b466755aaab9f74b188d9b67";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    liblxqt libqtxdg
+  ];
+
+  # Need to override the QT_PLUGINS_DIR variable from qt5
+  patchPhase = ''
+    PATTERN=\$\{QT_PLUGINS_DIR}
+    substituteInPlace src/CMakeLists.txt --replace "$PATTERN" $out/lib/qt5/plugins
+  '' + standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "LxQt platform integration plugin for Qt5 (let all Qt programs apply LxQt settings)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-runner.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-runner.nix
new file mode 100644
index 000000000000..0662aac06ad0
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-runner.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, kwindowsystem
+, libqtxdg
+, liblxqt
+, lxqt-globalkeys
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-runner";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "de6de66013e15f149526f6eee856aeef316a3198";
+    sha256 = "f13e3d9ce4eaf89b107ce8561ff22287de8abffdf11787e89e614af44967237f";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+	qt54.base qt54.tools qt54.x11extras qt54.script
+	kwindowsystem
+    libqtxdg liblxqt lxqt-globalkeys
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Launch applications quickly by typing commands";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/lxqt-session.nix b/pkgs/desktops/lxqt-0.9/core/lxqt-session.nix
new file mode 100644
index 000000000000..36889d00bb95
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/lxqt-session.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, libpthreadstubs, libXdmcp
+, qt54
+, kwindowsystem
+, libqtxdg
+, liblxqt
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-session";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "9877c3be90d00b94020ddd131a983864e1a77a62";
+    sha256 = "75344026c533648f63790f8c50978c65cb0ecceb382ab793ca6c991b1072c6cc";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    libpthreadstubs libXdmcp
+    kwindowsystem
+    libqtxdg liblxqt
+  ];
+
+  patchPhase = standardPatch;
+
+#  preConfigure = ''
+#    cmakeFlags="-DLIB_SUFFIX="
+#  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "session manager";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/obconf-qt.nix b/pkgs/desktops/lxqt-0.9/core/obconf-qt.nix
new file mode 100644
index 000000000000..02ea1d35a59f
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/obconf-qt.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, libconfig
+}:
+
+stdenv.mkDerivation rec {
+  basename = "obconf-qt";
+  version = "0.1.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "064f51c3d5b29f0f71bfc3e10946314c64db35e3";
+    sha256 = "71b6198a26443f0a99b1add28e9a1b8d0c20d28c83f97902b58287879dcd6861";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools
+    libconfig
+  ];
+
+  preConfigure = ''cmakeFlags="-DUSE_QT5=ON"'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "X composite manager configuration (for compton)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/core/pcmanfm-qt.nix b/pkgs/desktops/lxqt-0.9/core/pcmanfm-qt.nix
new file mode 100644
index 000000000000..dec3b617a9f3
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/core/pcmanfm-qt.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt54
+, lxqt-libfm
+, menu-cache
+, libpthreadstubs
+, libXdmcp
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "pcmanfm-qt";
+  version = "0.9.0";
+  name = "lxqt-${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "d73a7b33a693b769e0bcb026192cc87965778aa4";
+    sha256 = "6b4d0ce3064861b58e5ef0d26f9e7cff0b286a030b3d40bf41a483107093fc10";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    lxqt-libfm menu-cache
+    libpthreadstubs libXdmcp
+  ];
+
+  patchPhase = standardPatch;
+
+  meta = {
+    homepage = "http://wiki.lxde.org/en/PCManFM";
+    description = "file manager";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/data/lxmenu-data.nix b/pkgs/desktops/lxqt-0.9/data/lxmenu-data.nix
new file mode 100644
index 000000000000..59ffd0d4ce40
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/data/lxmenu-data.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchgit
+, automake, autoconf, libtool
+, glib, intltool
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxmenu-data";
+  version = "0.1.4";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "4a2342616c5cc2a089256ebb64e763ff7cb0d5a6";
+    sha256 = "90def64f86c97c2954914c621aee392e14bda1cfb0ae300dc95200455981ca45";
+  };
+
+  buildInputs = [ stdenv automake autoconf libtool glib intltool ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Data files for application menu";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/data/lxqt-common.nix b/pkgs/desktops/lxqt-0.9/data/lxqt-common.nix
new file mode 100644
index 000000000000..86c5ed90b4fc
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/data/lxqt-common.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchgit
+, cmake
+, qt54
+, kwindowsystem
+, liblxqt
+, libqtxdg
+, which
+, standardPatch
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-common";
+  version = "0.9.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "e400c79738b7251526d5e5317926f30a70d61801";
+    sha256 = "1bcfa6e3301e74471a21e849b42433d0e02c0c43eab2eb5482201ce21cb99389";
+  };
+
+  buildInputs = [
+    stdenv
+    cmake
+    qt54.base qt54.tools qt54.x11extras
+    kwindowsystem
+    liblxqt libqtxdg
+    which
+  ];
+
+  # - /etc/xdg => $out/etc/xdg
+  # - ${LXQT_ETC_XDG_DIR} => $out/etc/xdg
+  # - ${LXQT_SHARE_DIR} => $out/share/lxqt
+  # - Don't know what to do with the xsession files -- suppressing for now
+  # - 'which' => 'command -v'
+  patchPhase = ''
+    sed -i 's/^INSTALL_/#INSTALL_/' xsession/CMakeLists.txt
+	echo "INSTALL_SESSION_FILES(\"$out/share/xsessions\")" >> xsession/CMakeLists.txt
+    sed -i 's/if which dbus-launch/if command -v dbus-launch/' startlxqt.in;
+  '' + standardPatch;
+
+  # Patch the cmake installer file.
+  postConfigure = ''
+    sed -i s@/etc/xdg@$out/etc/xdg@g autostart/cmake_install.cmake
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Common data file required for running an lxde-qt session";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/default.nix b/pkgs/desktops/lxqt-0.9/default.nix
new file mode 100644
index 000000000000..96f42c651ba8
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/default.nix
@@ -0,0 +1,83 @@
+{ pkgs, newScope }: let
+
+callPackage = newScope (deps // lxqt_self);
+
+deps = rec { # lxqt-global dependency overrides should be here
+#  inherit (pkgs.gnome) libglade libwnck vte gtksourceview;
+#  inherit (pkgs.perlPackages) URI;
+};
+
+lxqt_self = rec {
+
+  #### NixOS support
+
+  inherit (pkgs) gvfs;
+  #xinitrc = "${lxqtsession}/etc/xdg/lxqt/xinitrc";
+
+  # Inputs for callPacakage arguments
+  kwindowsystem = pkgs.kde5.kwindowsystem;
+  kguiaddons = pkgs.kde5.kguiaddons;
+  standardPatch = ''
+    for file in $(find . -name CMakeLists.txt); do
+      substituteInPlace $file \
+        --replace DESTINATION\ \$\{LXQT_ETC_XDG_DIR} 'DESTINATION etc/xdg' \
+        --replace DESTINATION\ \$\{LXQT_SHARE_DIR} 'DESTINATION share/lxqt'
+    done
+  '';
+
+  # For compiling information, see:
+  # - http://wiki.lxde.org/en/Build_LXDE-Qt_From_Source
+  # - the lxde project on github
+
+  # packages are listed here in the same order as they are
+  # compiled by the build_all.sh script in the lxde-qt repository.
+
+  # first the autotools packages
+  lxqt-libfm-extras = callPackage ./base/libfm-extras.nix { };
+  menu-cache = callPackage ./base/menu-cache.nix { };
+  lxmenu-data = callPackage ./data/lxmenu-data.nix { };
+  lxqt-libfm = callPackage ./base/libfm.nix { };
+
+  # now the cmake packages
+
+  libqtxdg = callPackage ./base/libqtxdg.nix { };
+  liblxqt = callPackage ./base/liblxqt.nix { };
+  liblxqt-mount = callPackage ./base/liblxqt-mount.nix { };
+  libsysstat = callPackage ./base/libsysstat.nix { };
+
+  lxqt-session = callPackage ./core/lxqt-session.nix { };
+  lxqt-qtplugin = callPackage ./core/lxqt-qtplugin.nix { };
+  lxqt-globalkeys = callPackage ./core/lxqt-globalkeys.nix { };
+  lxqt-notificationd = callPackage ./core/lxqt-notificationd.nix { };
+  lxqt-about = callPackage ./core/lxqt-about.nix { };
+  lxqt-common = callPackage ./data/lxqt-common.nix { };
+  lxqt-config = callPackage ./core/lxqt-config.nix { };
+
+  # requires liboobs-1
+  #lxqt-admin = callPackage ./core/lxqt-admin.nix { };
+
+  lxqt-openssh-askpass = callPackage ./core/lxqt-openssh-askpass.nix { };
+  lxqt-panel = callPackage ./core/lxqt-panel.nix { };
+  lxqt-polkit_qt_1 = callPackage ./polkit-qt-1/default.nix { };
+  lxqt-policykit = callPackage ./core/lxqt-policykit.nix { };
+  lxqt-powermanagement = callPackage ./core/lxqt-powermanagement.nix { };
+  lxqt-runner = callPackage ./core/lxqt-runner.nix { };
+  lxqt-pcmanfm-qt = callPackage ./core/pcmanfm-qt.nix { };
+  lximage-qt = callPackage ./core/lximage-qt.nix { };
+
+  compton-conf = callPackage ./core/compton-conf.nix { };
+  #obconf-qt = callPackage ./core/obconf-qt.nix { };
+
+# TODO:
+# - [x] remove -DUSE_QT_5=ON where it's not needed
+# - [x] write a script to patch CMakeLists.txt for various paths
+# - [x] need to fix Qt's translation path, so translations are stored in the correct place in /nix/store but read from /run/current-system/sw/
+# - [ ] need to do something with Qt's plugin path, see http://doc.qt.io/qt-5/deployment-plugins.html
+# - [ ] lxqt-common: figure out what to do with the xsession files
+# - [ ] test whether `-DLIB_SUFFIX` can be removed from everywhere
+# - [ ] install lxqt.desktop in `desktops` package somehow (see desktops/xfce.desktop)
+# - [ ] install lxqt.desktop from lxqt-common/xsession to $out/share/xsessions (see xfce4-session/share/xsessions/xfce.desktop)
+# - [ ] add maintainers metadata
+};
+
+in lxqt_self
diff --git a/pkgs/desktops/lxqt-0.9/getLxqtRev.sh b/pkgs/desktops/lxqt-0.9/getLxqtRev.sh
new file mode 100755
index 000000000000..2b565f8e317e
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/getLxqtRev.sh
@@ -0,0 +1,3 @@
+#!/usr/bin/env bash
+
+git ls-remote https://github.com/lxde/$1 'refs/tags/*^{}'
diff --git a/pkgs/desktops/lxqt-0.9/polkit-qt-1/default.nix b/pkgs/desktops/lxqt-0.9/polkit-qt-1/default.nix
new file mode 100644
index 000000000000..3ab6058bc398
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/polkit-qt-1/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit, cmake, qt54, pkgconfig, polkit, glib }:
+
+stdenv.mkDerivation rec {
+  basename = "polkit-qt-1";
+  version = "0.112.0";
+  name = "lxqt-${basename}-${version}";
+
+  src = fetchgit {
+    url = "git://anongit.kde.org/polkit-qt-1";
+    rev = "40afa675bfa4cacd95487ce8b0544654c5f34e21";
+    sha256 = "91c9ca0d67e0ab85da7274b30b201d4ccc6e5fb2b1ad904e93be4c7fe40d8472";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [ polkit glib qt54.base ];
+
+  # Need to override the installation directory
+  patchPhase = ''
+    PATTERN=\$\{POLKITQT-1_INSTALL_DIR}
+    substituteInPlace PolkitQt-1Config.cmake.in --replace "$PATTERN" $out
+  '';
+
+  preConfigure = ''cmakeFlags="-DUSE_QT5=ON"'';
+
+  meta = {
+    description = "A Qt 5 wrapper around PolKit";
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.9/todos.md b/pkgs/desktops/lxqt-0.9/todos.md
new file mode 100644
index 000000000000..36bc9d48f409
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/todos.md
@@ -0,0 +1,6 @@
+TODOs:
+
+- [ ] figure out how to make sure Qt sees the plugins from core/lxqt-qtplugin, and which directory should we install the plugins to?
+    - see http://qt-project.org/doc/qt-5/deployment-plugins.html
+    - see README in lxqt-qtplugin repository
+- [ ] lxqt-common: I suppress the installation of .desktop session files for kdm/xdm; what should be done?
diff --git a/pkgs/desktops/lxqt-0.9/updateRev.sh b/pkgs/desktops/lxqt-0.9/updateRev.sh
new file mode 100755
index 000000000000..8ec441bc1ced
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.9/updateRev.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env bash
+
+set -e
+
+FILE=$1
+TAG=$2
+
+basename=$(sed -n 's#.*basename *= *"\([^"]*\)".*#\1#p' $FILE)
+echo basename: $basename
+
+URL=$(sed -n 's#.*url *= *"\([^"]*\)".*#\1#p' $FILE)
+URL=$(eval echo $URL)
+echo url: $URL
+
+if [[ "$TAG" == "" ]]; then
+  TAG=$(sed -n 's#.*version *= *"\([^"]*\)".*#\1#p' $FILE)
+fi
+echo tag: $TAG
+
+X=$(git ls-remote $URL "refs/tags/$TAG^\{\}")
+REV=$(echo "$X" | cut -f 1)
+echo rev: $REV
+
+X=$(../../build-support/fetchgit/nix-prefetch-git "$URL" "$REV")
+SHA256=$(echo "$X" | tail --lines=1)
+echo sha256: $SHA256
+
+sed -i 's#version *= *"[^"]*"#version = "'$TAG'"#' $FILE
+sed -i 's#rev *= *"[^"]*"#rev = "'$REV'"#' $FILE
+sed -i 's#sha256 *= *"[^"]*"#sha256 = "'$SHA256'"#' $FILE
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cf9fed11ae2..952bba24cb63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13583,6 +13583,9 @@ let
 
   hsetroot = callPackage ../tools/X11/hsetroot { };
 
+  lxqt = lxqt09;
+  lxqt09 = recurseIntoAttrs (import ../desktops/lxqt-0.9 { inherit pkgs newScope; });
+
   kakasi = callPackage ../tools/text/kakasi { };
 
   kde4 = recurseIntoAttrs pkgs.kde414;
