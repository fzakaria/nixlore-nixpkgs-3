From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] New package: lxqt 0.7
Date: Wed, 01 Oct 2014 07:39:53 +0000
Message-ID: <4347.patch.105a868d8c46@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347/commits/105a868d8c465afbffe0ed9c316b1110ca1d37cd
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds packages and a service for lxqt 0.7, a desktop manager
---
 .../services/x11/desktop-managers/default.nix |  2 +-
 .../services/x11/desktop-managers/lxqt07.nix  | 58 ++++++++++++++++++
 pkgs/desktops/lxqt-0.7/base/liblxqt-mount.nix | 29 +++++++++
 pkgs/desktops/lxqt-0.7/base/liblxqt.nix       | 31 ++++++++++
 pkgs/desktops/lxqt-0.7/base/libqtxdg.nix      | 27 +++++++++
 pkgs/desktops/lxqt-0.7/base/libsysstat.nix    | 26 ++++++++
 .../lxqt-0.7/base/lxqt-globalkeys.nix         | 33 +++++++++++
 .../lxqt-0.7/base/lxqt-notificationd.nix      | 30 ++++++++++
 pkgs/desktops/lxqt-0.7/base/menu-cache.nix    | 35 +++++++++++
 pkgs/desktops/lxqt-0.7/core/compton-conf.nix  | 32 ++++++++++
 pkgs/desktops/lxqt-0.7/core/lximage-qt.nix    | 38 ++++++++++++
 pkgs/desktops/lxqt-0.7/core/lxqt-about.nix    | 33 +++++++++++
 .../lxqt-0.7/core/lxqt-config-randr.nix       | 35 +++++++++++
 pkgs/desktops/lxqt-0.7/core/lxqt-config.nix   | 37 ++++++++++++
 .../lxqt-0.7/core/lxqt-openssh-askpass.nix    | 32 ++++++++++
 pkgs/desktops/lxqt-0.7/core/lxqt-panel.nix    | 59 +++++++++++++++++++
 .../desktops/lxqt-0.7/core/lxqt-policykit.nix | 35 +++++++++++
 .../lxqt-0.7/core/lxqt-powermanagement.nix    | 42 +++++++++++++
 pkgs/desktops/lxqt-0.7/core/lxqt-qtplugin.nix | 34 +++++++++++
 pkgs/desktops/lxqt-0.7/core/lxqt-runner.nix   | 34 +++++++++++
 pkgs/desktops/lxqt-0.7/core/lxqt-session.nix  | 33 +++++++++++
 pkgs/desktops/lxqt-0.7/core/pcmanfm-qt.nix    | 36 +++++++++++
 pkgs/desktops/lxqt-0.7/data/lxmenu-data.nix   | 30 ++++++++++
 pkgs/desktops/lxqt-0.7/data/lxqt-common.nix   | 43 ++++++++++++++
 pkgs/desktops/lxqt-0.7/default.nix            | 44 ++++++++++++++
 .../libraries/qt-4.x/4.8/default.nix          |  1 +
 pkgs/top-level/all-packages.nix               |  1 +
 27 files changed, 869 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/x11/desktop-managers/lxqt07.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/liblxqt-mount.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/liblxqt.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/libqtxdg.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/libsysstat.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/lxqt-globalkeys.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/lxqt-notificationd.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/base/menu-cache.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/compton-conf.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lximage-qt.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-about.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-config.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-openssh-askpass.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-panel.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-policykit.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-powermanagement.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-qtplugin.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-runner.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/lxqt-session.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/core/pcmanfm-qt.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/data/lxmenu-data.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/data/lxqt-common.nix
 create mode 100644 pkgs/desktops/lxqt-0.7/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 43e04a3076c6..87f8f015c298 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -18,7 +18,7 @@ in
   # determines the default: later modules (if enabled) are preferred.
   # E.g., if KDE is enabled, it supersedes xterm.
   imports = [
-    ./none.nix ./xterm.nix ./xfce.nix ./kde4.nix ./kde4_next.nix
+    ./none.nix ./xterm.nix ./lxqt07.nix ./xfce.nix ./kde4.nix ./kde4_next.nix
     ./e17.nix ./e18.nix ./e19.nix ./gnome3.nix ./xbmc.nix
   ];
 
diff --git a/nixos/modules/services/x11/desktop-managers/lxqt07.nix b/nixos/modules/services/x11/desktop-managers/lxqt07.nix
new file mode 100644
index 000000000000..610b3774bc81
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/lxqt07.nix
@@ -0,0 +1,58 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.xserver.desktopManager.lxqt07;
+
+in
+
+{
+  options = {
+
+    services.xserver.desktopManager.lxqt07.enable = mkOption {
+      default = false;
+      example = false;
+      description = "Enable the lxqt 0.7 desktop manager.";
+    };
+
+  };
+
+  config = mkIf (config.services.xserver.enable && cfg.enable) {
+
+    services.xserver.desktopManager.session = singleton
+      { name = "lxqt07";
+        start = ''
+          exec ${pkgs.lxqt07.lxqt-common}/bin/startlxqt
+        '';
+      };
+
+    environment.systemPackages = [
+      pkgs.lxqt07.compton-conf
+      pkgs.lxqt07.lximage-qt
+      pkgs.lxqt07.lxqt-about
+      pkgs.lxqt07.lxqt-globalkeys
+      pkgs.lxqt07.lxqt-notificationd
+      pkgs.lxqt07.lxqt-openssh-askpass
+      pkgs.lxqt07.lxqt-panel
+      pkgs.lxqt07.lxqt-policykit
+      pkgs.lxqt07.lxqt-powermanagement
+      pkgs.lxqt07.lxqt-qtplugin
+      pkgs.lxqt07.lxqt-runner
+      pkgs.lxqt07.lxqt-session
+      pkgs.lxqt07.lxqt-common
+      pkgs.lxqt07.lxqt-config
+      pkgs.lxqt07.lxqt-config-randr
+      pkgs.lxqt07.lxmenu-data
+      pkgs.lxqt07.menu-cache
+      pkgs.lxqt07.pcmanfm-qt
+    ];
+
+    # Link some extra directories in /run/current-system/software/share
+    environment.pathsToLink =
+      [ "/share/lxqt" "/share/desktop-directories" ];
+
+  };
+
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/liblxqt-mount.nix b/pkgs/desktops/lxqt-0.7/base/liblxqt-mount.nix
new file mode 100644
index 000000000000..4591f59325d3
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/liblxqt-mount.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit
+, cmake
+, qt48
+
+# lxqt dependencies
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "liblxqt-mount";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "8f6d850989e7e7380a2a61ca72e9df148f43e738";
+    sha256 = "a0d27a41b84f1805a84fd97d38ab8bf66e4794fecbb467197a69771d9c1e6c01";
+  };
+
+  buildInputs = [ stdenv cmake qt48 liblxqt ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to manage removable devices";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/liblxqt.nix b/pkgs/desktops/lxqt-0.7/base/liblxqt.nix
new file mode 100644
index 000000000000..0e600e36be69
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/liblxqt.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchgit
+, cmake
+, qt48
+
+# lxqt dependencies
+, libqtxdg
+}:
+
+stdenv.mkDerivation rec {
+  basename = "liblxqt";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "948bc69d2e574bf0243bb79d84f366426e833ecc";
+    sha256 = "53f206078da0eec56f1b5505c7e1ec33ba2bd71015d5aea58b7429678f1d25c6";
+  };
+
+  buildInputs = [ stdenv cmake qt48 libqtxdg ];
+
+  #preConfigure = ''cmakeFlags="-DLXQT_ETC_XDG_DIR=$out/etc/xdg"'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Common base library for most lxde-qt components";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/libqtxdg.nix b/pkgs/desktops/lxqt-0.7/base/libqtxdg.nix
new file mode 100644
index 000000000000..178672a89536
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/libqtxdg.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit
+, cmake
+, file # libmagic.so
+, qt48
+}:
+
+stdenv.mkDerivation rec {
+  basename = "libqtxdg";
+  version = "0.5.3";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "8199feb8b8484147eff2ea622f0a6169208766ea";
+    sha256 = "4291e837d072b7c2b7737b6ef897bb85e38d5d1102ad1a6c195ca71245f21490";
+  };
+
+  buildInputs = [ stdenv cmake qt48 file ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library providing freedesktop.org specs implementations for Qt";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/libsysstat.nix b/pkgs/desktops/lxqt-0.7/base/libsysstat.nix
new file mode 100644
index 000000000000..24948a7a2bf0
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/libsysstat.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchgit
+, cmake
+, qt48
+}:
+
+stdenv.mkDerivation rec {
+  basename = "libsysstat";
+  version = "0.1.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "574dee2d9c6b6f13caa14089bbbe13a9bfa6555e";
+    sha256 = "df2cfd4de1661b9dc0c76475609ff1e07d84eb412711ab08e5c1a8e5db7669b4";
+  };
+
+  buildInputs = [ stdenv cmake qt48 ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Library used to query system statistics (net status, system resource usage, ...etc)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/lxqt-globalkeys.nix b/pkgs/desktops/lxqt-0.7/base/lxqt-globalkeys.nix
new file mode 100644
index 000000000000..d109c2ed06c5
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/lxqt-globalkeys.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit
+, cmake
+, qt48
+
+# lxqt dependencies
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-globalkeys";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "5ceb74d79140fa487535cee17854db2aba99bdb4";
+    sha256 = "58af2329f4d01cbe7fdb55fbd13fdadd4db99fa616f34ea1c0bb5316e14791eb";
+  };
+
+  buildInputs = [ stdenv cmake qt48 liblxqt ];
+
+  #preConfigure = ''cmakeFlags="-DLXQT_ETC_XDG_DIR=$out/etc/xdg"'';
+
+  #preInstall = ''mkdir -p $out/etc/xdg'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Daemon and library for global keyboard shortcuts registration";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/lxqt-notificationd.nix b/pkgs/desktops/lxqt-0.7/base/lxqt-notificationd.nix
new file mode 100644
index 000000000000..2cb76ea0fe55
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/lxqt-notificationd.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchgit
+, cmake
+, qt48
+
+# lxqt dependencies
+, libqtxdg
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-notificationd";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "4980c4ab7d0a3cbd67b0a065fab30f8f16a71da1";
+    sha256 = "6d914e89f156767911ffa8432e21471491dea94cc185d26331ff4f0de992ca00";
+  };
+
+  buildInputs = [ stdenv cmake qt48 libqtxdg liblxqt ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Notification daemon and library";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/base/menu-cache.nix b/pkgs/desktops/lxqt-0.7/base/menu-cache.nix
new file mode 100644
index 000000000000..ffbb46f78a86
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/base/menu-cache.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchgit, pkgconfig
+, automake, autoconf, libtool
+, gtk_doc
+, glib
+, libfm
+}:
+
+stdenv.mkDerivation rec {
+  basename = "menu-cache";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "d6cc1d6c10e841f74f24710a96c0ed6d7baf364a";
+    sha256 = "34cbcfcad2f40766ea308a7884d6ccbeca6a8c8c192d65b58abbd6a0ca16d388";
+  };
+
+  buildInputs = [ stdenv pkgconfig automake autoconf libtool gtk_doc glib libfm ];
+
+  # For some reason, libfm doesn't produce pkgconfig/libfm-extra.pm, so we need to set the LIBFM flags explicitly here
+  preConfigure = ''
+    export LIBFM_EXTRA_CFLAGS="-I${libfm}/include"
+    export LIBFM_EXTRA_LIBS="-L${libfm}/lib -lfm-extra"
+    ./autogen.sh
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    #description = "";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/compton-conf.nix b/pkgs/desktops/lxqt-0.7/core/compton-conf.nix
new file mode 100644
index 000000000000..3494cba9e0f7
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/compton-conf.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libconfig
+}:
+
+stdenv.mkDerivation rec {
+  basename = "compton-conf";
+  version = "0.1.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "3e095cd927a8e2fa6b4b7fb1fab1efbb7a051415";
+    sha256 = "a725a4f92e05c374ccbc0e5fe78926fbcb4179a62272111946d6278bf354a6c8";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libconfig
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "X composite manager configuration (for compton)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lximage-qt.nix b/pkgs/desktops/lxqt-0.7/core/lximage-qt.nix
new file mode 100644
index 000000000000..60f6022acdf7
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lximage-qt.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libexif
+, libfm
+, libpthreadstubs
+, libXdmcp
+
+, pcmanfm-qt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lximage-qt";
+  version = "0.2.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "17669ee2195d145343f4a5ee0f431a2c3067ce08";
+    sha256 = "b56d69bda51ae90f435eeb59ec1bc9bae07c55691928ca54ed1c4c9064e60e3e";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+	libexif libfm libpthreadstubs libXdmcp
+	pcmanfm-qt
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Image viewer";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix
new file mode 100644
index 000000000000..5196d435f039
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+#, libqtxdg
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-about";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "11ec27fd2d0ddce685add5c4db7eceb5bdc39d19";
+    sha256 = "c92030babb0737c0d770e3cb4bfeab86afccf5a3b44a00c9cefc5a37caa3d665";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    liblxqt
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "About dialog for lxde-qt";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix
new file mode 100644
index 000000000000..11354240d31e
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libX11
+, xrandr
+#, libqtxdg
+#, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-config-randr";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "7a8fcd1ff7e15bdc0a8166d299c7eddb165b5c55";
+    sha256 = "3b5591845b56fafa360add998f2e09536691124f6ca182393a637a31e706ad54";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libX11 xrandr
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Simple monitor configuration";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-config.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-config.nix
new file mode 100644
index 000000000000..f2fc3e8f55ee
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-config.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libqtxdg
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-config";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "b2ce0d1833158eeb6fac7753b2c447cb0a707352";
+    sha256 = "14926060f4b05535ea6c05945d69cbb3af37563fbb4c5a0ac90d053d044e1f35";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libqtxdg liblxqt
+  ];
+
+  patchPhase = ''
+    substituteInPlace src/CMakeLists.txt --replace /etc/xdg $out/etc/xdg
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "System configuration (control center)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-openssh-askpass.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-openssh-askpass.nix
new file mode 100644
index 000000000000..a7b92cbf7565
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-openssh-askpass.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-openssh-askpass";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "e193f70354922794ae9c09f79e00c5ce60cbd135";
+    sha256 = "166ce92f8f6b1cf7163b08df17e251cd325ea9370e8fe7088cf0bb53b3263e88";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    liblxqt
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Tool used with openssh to prompt the user for password";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-panel.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-panel.nix
new file mode 100644
index 000000000000..e9788a07862b
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-panel.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libpthreadstubs
+, libxcb # Can be removed?
+, libXcomposite
+, libXdmcp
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
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-panel";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "07886404bd273846a785bf2ebd0260894380752e";
+    sha256 = "00907276bc3c09105e26cd09875cd1ef3ba4d1c984efe5e0789c024d7e8b953b";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libpthreadstubs libxcb libXcomposite libXdmcp
+    libqtxdg liblxqt liblxqt-mount lxqt-globalkeys libsysstat
+    menu-cache
+    icu alsaLib pulseaudio lm_sensors
+  ];
+
+  # Patch cmake_install.cmake so that it doesn't try to install to /etc/xdg or /run/current-system/sw/etc/xdg
+  postConfigure = ''
+    sed -i "s@\"[^ \"]*/etc/xdg@\"$out/etc/xdg@" panel/cmake_install.cmake
+  '';
+
+  #preInstall = ''mkdir -p ${out}/etx/xdg'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Desktop panel";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-policykit.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-policykit.nix
new file mode 100644
index 000000000000..08e1aa77c70a
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-policykit.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, polkit_qt_1
+, libqtxdg
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-policykit";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "6b07fdde4c99989128d1ed4cd7cb240a3743e97d";
+    sha256 = "c63d752669659a784974dec5cc740f7be22ffb11616d0132a38267f579ca4049";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    polkit_qt_1
+    libqtxdg liblxqt
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Policykit authentication agent";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-powermanagement.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-powermanagement.nix
new file mode 100644
index 000000000000..226c6850fd10
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-powermanagement.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libpthreadstubs, libXdmcp
+
+, libqtxdg
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-powermanagement";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "3eda208f9c5c1802fb5e184a5221edeb73f5e7c5";
+    sha256 = "c326f8059de6178fdb8d641d1db7f6eee53bd4e8e1d9610ea1e635b6cf9dce62";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libpthreadstubs libXdmcp
+    libqtxdg liblxqt
+  ];
+
+  patchPhase = ''
+    substituteInPlace src/lid.cpp --replace qt4/QtCore/qobject.h QObject
+    substituteInPlace src/lidwatcher.cpp --replace qt4/QtCore/qprocess.h QProcess
+    substituteInPlace src/lidwatcher.cpp --replace qt4/QtCore/qtextstream.h QTextStream
+  '';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Daemon use for power management and auto-suspend";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-qtplugin.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-qtplugin.nix
new file mode 100644
index 000000000000..49a5f5941b99
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-qtplugin.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-qtplugin";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "f1bcaeb9ecfdf179d104441159f25da8eed16415";
+    sha256 = "ece1ee19cbc666774bd90cf4ba035d2720677f66252ae5349fcd73c6c4d11f6e";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    liblxqt
+  ];
+
+  preConfigure = ''cmakeFlags="-DQT_PLUGINS_DIR=$out/lib/qt4/plugins"'';
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "LxQt platform integration plugin for Qt 4 (let all Qt programs apply LxQt settings)";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-runner.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-runner.nix
new file mode 100644
index 000000000000..ce64057815b1
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-runner.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libqtxdg
+, liblxqt
+, lxqt-globalkeys
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-runner";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "1f323d9b53868218765620646a6b7903791867c5";
+    sha256 = "190b0ab183a95dbcc126a53997c2e1028f5752d720006ad34ec9b698eb4c68cb";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libqtxdg liblxqt lxqt-globalkeys
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "Launch applications quickly by typing commands";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-session.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-session.nix
new file mode 100644
index 000000000000..017b0cf6cd43
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-session.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libqtxdg
+, liblxqt
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-session";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "1de464107a9dedb46f7424e8fd35d5e774327314";
+    sha256 = "dc7d34081bd833eb5578cdffe98de0f1aececf5641d141854d42c6bad7132af9";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libqtxdg liblxqt
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "session manager";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/core/pcmanfm-qt.nix b/pkgs/desktops/lxqt-0.7/core/pcmanfm-qt.nix
new file mode 100644
index 000000000000..f816c829f84e
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/core/pcmanfm-qt.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchgit, pkgconfig
+, cmake
+, qt48
+
+, libfm
+, menu-cache
+, libpthreadstubs
+, libXdmcp
+}:
+
+stdenv.mkDerivation rec {
+  basename = "pcmanfm-qt";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "e20179a751d63ee928a369c06b2d469c3b120b87";
+    sha256 = "720aa7aba5a617b4d627e562d23c5a4b0b1fc4efceb37ae05215c55060f698a7";
+  };
+
+  buildInputs = [
+    stdenv pkgconfig
+    cmake qt48
+    libfm menu-cache
+    libpthreadstubs libXdmcp
+  ];
+
+  meta = {
+    homepage = "http://www.lxqt.org";
+    description = "file manager + desktop manager";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.ellis ];
+  };
+}
diff --git a/pkgs/desktops/lxqt-0.7/data/lxmenu-data.nix b/pkgs/desktops/lxqt-0.7/data/lxmenu-data.nix
new file mode 100644
index 000000000000..59ffd0d4ce40
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/data/lxmenu-data.nix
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
diff --git a/pkgs/desktops/lxqt-0.7/data/lxqt-common.nix b/pkgs/desktops/lxqt-0.7/data/lxqt-common.nix
new file mode 100644
index 000000000000..1e01c93e462a
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/data/lxqt-common.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchgit
+, cmake
+, qt48
+}:
+
+stdenv.mkDerivation rec {
+  basename = "lxqt-common";
+  version = "0.7.0";
+  name = "${basename}-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/lxde/${basename}.git";
+    rev = "6ee1eeeb8b5e502b1a114ee0fc5385f7ef9f8431";
+    sha256 = "4de5ffaf8261c6072068b562ab5bc9c1fbefbf10c52292d62de97521c1e46f21";
+  };
+
+  buildInputs = [ stdenv cmake qt48 ];
+
+  # Delete the lines which pull in liblxqt, since CMake will try to install into the liblxqt paths.
+  # Also, the xsession files should be installed to $out/usr rather than /usr/share
+  patchPhase = ''
+    sed -i '8,10d' CMakeLists.txt
+    substituteInPlace "xsession/CMakeLists.txt" --replace /usr/share $out/usr
+  '';
+
+  # Set the variable which would have been acquired from liblxqt.
+  preConfigure = ''
+    cmakeFlags="-DLXQT_ETC_XDG_DIR=$out/etc/xdg -DLXQT_SHARE_DIR=$out/share/lxqt"
+  '';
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
diff --git a/pkgs/desktops/lxqt-0.7/default.nix b/pkgs/desktops/lxqt-0.7/default.nix
new file mode 100644
index 000000000000..2bbdee184a37
--- /dev/null
+++ b/pkgs/desktops/lxqt-0.7/default.nix
@@ -0,0 +1,44 @@
+{ pkgs, newScope }: let
+
+callPackage = newScope (deps // lxqt_self);
+
+deps = rec { # lxqt-global dependency overrides should be here
+  inherit (pkgs.gnome) libglade libwnck vte gtksourceview;
+  inherit (pkgs.perlPackages) URI;
+};
+
+lxqt_self = rec { # the lines are very long but it seems better than the even-odd line approach
+
+  #### NixOS support
+
+  #inherit (pkgs) gvfs;
+  #xinitrc = "${lxqtsession}/etc/xdg/lxqt/xinitrc";
+
+  libqtxdg = callPackage ./base/libqtxdg.nix { };
+  liblxqt = callPackage ./base/liblxqt.nix { };
+  liblxqt-mount = callPackage ./base/liblxqt-mount.nix { };
+  lxqt-globalkeys = callPackage ./base/lxqt-globalkeys.nix { };
+  lxqt-notificationd = callPackage ./base/lxqt-notificationd.nix { };
+  libsysstat = callPackage ./base/libsysstat.nix { };
+  menu-cache = callPackage ./base/menu-cache.nix { };
+
+  lxqt-panel = callPackage ./core/lxqt-panel.nix { };
+  pcmanfm-qt = callPackage ./core/pcmanfm-qt.nix { };
+  lxqt-session = callPackage ./core/lxqt-session.nix { };
+  lxqt-runner = callPackage ./core/lxqt-runner.nix { };
+  lxqt-qtplugin = callPackage ./core/lxqt-qtplugin.nix { };
+  lxqt-policykit = callPackage ./core/lxqt-policykit.nix { };
+  lxqt-openssh-askpass = callPackage ./core/lxqt-openssh-askpass.nix { };
+  lxqt-powermanagement = callPackage ./core/lxqt-powermanagement.nix { };
+  lximage-qt = callPackage ./core/lximage-qt.nix { };
+  lxqt-config = callPackage ./core/lxqt-config.nix { };
+  lxqt-config-randr = callPackage ./core/lxqt-config-randr.nix { };
+  # ...
+  compton-conf = callPackage ./core/compton-conf.nix { };
+  lxqt-about = callPackage ./core/lxqt-about.nix { };
+
+  lxqt-common = callPackage ./data/lxqt-common.nix { };
+  lxmenu-data = callPackage ./data/lxmenu-data.nix { };
+}; # lxqt_self
+
+in lxqt_self
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 1679b4953e77..4d0fea87300e 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation rec {
       -demosdir $out/share/doc/${name}/demos
       -datadir $out/share/${name}
       -translationdir $out/share/${name}/translations
+      -sysconfdir /run/current-system/sw/etc/xdg
     "
   '' + optionalString stdenv.isDarwin ''
     export CXX=clang++
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21381e7ac953..90e86ba59486 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11437,6 +11437,7 @@ let
   xfce = xfce4_10;
   xfce4_10 = recurseIntoAttrs (import ../desktops/xfce { inherit pkgs newScope; });
 
+  lxqt07 = recurseIntoAttrs (import ../desktops/lxqt-0.7 { inherit pkgs newScope; });
 
   ### SCIENCE
 
