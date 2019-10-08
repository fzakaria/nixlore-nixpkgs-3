From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] signon-ui: init at 0.17.02
Date: Tue, 08 Oct 2019 15:30:29 +0000
Message-ID: <70754.patch.318ed2f5ae2d@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/318ed2f5ae2d8eb7cdf2d61f5684b632ac9d0ffc
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add signon-ui binary in order to use KDE online accounts integration in the future
---
 .../libraries/signon-ui/default.nix           | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/libraries/signon-ui/default.nix

diff --git a/pkgs/development/libraries/signon-ui/default.nix b/pkgs/development/libraries/signon-ui/default.nix
new file mode 100644
index 000000000000..8466b0fc965e
--- /dev/null
+++ b/pkgs/development/libraries/signon-ui/default.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  qt5,
+  lib,
+  fetchFromGitLab,
+  libnotify,
+  pkgconfig,
+  qtbase,
+  qmake,
+  signond,
+  qtwebkit-plugins,
+  qtwebkit,
+  qtwebengine,
+  accounts-qt,
+  libproxy,
+  gdk-pixbuf
+}:
+
+
+qt5.mkDerivation rec {
+  name = "signon-ui";
+  version = "0.17.02";
+
+  src = fetchFromGitLab {
+    repo = "${name}";
+    owner = "accounts-sso";
+    rev = "3acb6541";
+    sha256 = "1821k48mz99pajv0iv97k80b7g4j8g1xc1xqpqdvb1ijn33yy12g";
+  };
+
+  PKG_CONFIG_PATH="${accounts-qt}/lib/pkgconfig";
+
+  preConfigure = ''
+    # Do not install tests
+    echo 'INSTALLS =' >>tests/unit/tst_inactivity_timer.pro
+    echo 'INSTALLS =' >>tests/unit/tst_signon_ui.pro
+  '';
+
+  nativeBuildInputs = [
+    qmake
+    pkgconfig
+  ];
+
+  buildInputs = [
+    qtbase
+    signond
+    qtwebkit-plugins
+    qtwebkit
+    accounts-qt
+    qtwebengine
+    libnotify
+    libproxy
+    gdk-pixbuf
+  ];
+
+  meta = with stdenv.lib; {
+    description = "UI component responsible for handling the user interactions which can happen during the login process of an online account";
+    homepage = https://gitlab.com/accounts-sso/signon-ui;
+    platforms = platforms.linux;
+
+    license = with licenses; [
+      lgpl21
+    ];
+
+    maintainers = [ maintainers.konstantsky ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 739e1be87788..13bac6d79f06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14136,6 +14136,8 @@ in
 
     signond = libsForQt5.callPackage ../development/libraries/signond { };
 
+    signon-ui = libsForQt5.callPackage ../development/libraries/signon-ui { };
+
     qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
 
     qmltermwidget = callPackage ../development/libraries/qmltermwidget {
