From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/36] deepin.deepin-anything: init at 0.0.4
Date: Sun, 16 Dec 2018 19:09:53 +0000
Message-ID: <52403.patch.83b93de30658@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403/commits/83b93de306586518e65602218811f6c9dcf834a2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-anything/default.nix        | 45 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/desktops/deepin/deepin-anything/default.nix

diff --git a/pkgs/desktops/deepin/deepin-anything/default.nix b/pkgs/desktops/deepin/deepin-anything/default.nix
new file mode 100644
index 000000000000..5862242b3e6d
--- /dev/null
+++ b/pkgs/desktops/deepin/deepin-anything/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, qtbase, python, deepin }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "deepin-anything";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "0b3mz9hk1nv4kbjaknwcjajksvm55f0nb6zx2iwv3a61yf4yw6wv";
+  };
+
+  nativeBuildInputs = [
+    python
+    deepin.setupHook
+  ];
+
+  buildInputs = [
+    qtbase
+  ];
+
+  postPatch = ''
+    searchHardCodedPaths
+    patchShebangs .
+    sed -i -e 's,PREFIX=/usr,PREFIX=$(PREFIX),' -e 's,LIB_INSTALL_DIR=/usr,LIB_INSTALL_DIR=$(PREFIX),' Makefile
+    sed -i -e 's,/lib/systemd,$$PREFIX/lib/systemd,' server/src/src.pro
+    fixPath $out /usr/bin/deepin-anything-server server/deepin-anything-server.service
+
+    sed -i -e 's,$(DESTDIR)/usr,$(PREFIX),' Makefile
+  '';
+
+  makeFlags = [ "DEB_HOST_MULTIARCH=" "PREFIX=$(out)" ];
+
+  passthru.updateScript = deepin.updateScript { inherit name; };
+
+  meta = with stdenv.lib; {
+    description = "Deepin Anything file search tool";
+    homepage = https://github.com/linuxdeepin/deepin-anything;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index acaf781373eb..ef323824b2bb 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -16,6 +16,7 @@ let
     dde-polkit-agent = callPackage ./dde-polkit-agent { };
     dde-qt-dbus-factory = callPackage ./dde-qt-dbus-factory { };
     dde-session-ui = callPackage ./dde-session-ui { };
+    deepin-anything = callPackage ./deepin-anything { };
     deepin-desktop-base = callPackage ./deepin-desktop-base { };
     deepin-desktop-schemas = callPackage ./deepin-desktop-schemas { };
     deepin-gettext-tools = callPackage ./deepin-gettext-tools { };
