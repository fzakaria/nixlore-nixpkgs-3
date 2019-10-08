From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] accounts-qml-module: init at 0.7
Date: Tue, 08 Oct 2019 15:30:38 +0000
Message-ID: <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/d6c2235cf4dfd293d3a600592511c30efdd1fe57
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by kde kcm kaccounts module
---
 .../services/x11/desktop-managers/plasma5.nix |  1 +
 .../kde/kaccounts-integration.nix             |  4 +-
 .../libraries/accounts-qml-module/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/accounts-qml-module/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 07b2790d4d5c..bb682545c0d5 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -355,6 +355,7 @@ in
        kdeApplications.kaccounts-providers
        kdeApplications.kaccounts-integration
        kdeApplications.signon-kwallet-extension
+       libsForQt5.accounts-qml-module
        pkgs.kio-gdrive
        pkgs.telepathy-mission-control
        pkgs.telepathy-haze
diff --git a/pkgs/applications/kde/kaccounts-integration.nix b/pkgs/applications/kde/kaccounts-integration.nix
index 40844ad6beaa..014a2dd62d3d 100644
--- a/pkgs/applications/kde/kaccounts-integration.nix
+++ b/pkgs/applications/kde/kaccounts-integration.nix
@@ -8,7 +8,8 @@
   accounts-qt,
   signond,
   signon-plugin-oauth2,
-  signon-ui
+  signon-ui,
+  accounts-qml-module
 }:
 
 mkDerivation {
@@ -27,6 +28,7 @@ mkDerivation {
     signond
     signon-plugin-oauth2
     signon-ui
+    accounts-qml-module
   ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
new file mode 100644
index 000000000000..e0ada4ea4b1a
--- /dev/null
+++ b/pkgs/development/libraries/accounts-qml-module/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, mkDerivation, fetchFromGitLab, pkgconfig, qmake, accounts-qt, qttools, signond, qtdeclarative, qtbase }:
+
+mkDerivation rec {
+  pname = "accounts-qml-module";
+  version = "0.7";
+
+  src = fetchFromGitLab {
+    sha256 = "0m9zvhx5vkbixxlqy8fszgbkx6cvxa82cfxz23x068ikl33hm941";
+    rev = "VERSION_${version}";
+    repo = "accounts-qml-module";
+    owner = "accounts-sso";
+  };
+
+  buildInputs = [ accounts-qt qtdeclarative qttools signond qtbase ];
+  nativeBuildInputs = [ pkgconfig qmake ];
+
+  qmakeFlags = [
+    "CONFIG+=no_docs"
+  ];
+
+  preConfigure = ''
+    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
+    substituteInPlace common-project-config.pri --replace '-Werror' ' '
+    substituteInPlace accounts-qml-module.pro --replace 'tests' ' '
+  '';
+
+  installPhase = ''
+    mkdir -p $out/${qtbase.qtQmlPrefix}
+    mv src/Ubuntu  $out/${qtbase.qtQmlPrefix}
+  '';
+
+
+  meta = with stdenv.lib; {
+    description = "This QML module provides an API to manage the user's online accounts and get their authentication data.";
+    homepage = https://gitlab.com/accounts-sso;
+    license = licenses.lgpl21;
+    platforms = with platforms; linux;
+    maintainers = [ maintainers.konstantsky ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfceb97f2e77..ba85ccc379d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14078,6 +14078,8 @@ in
 
     accounts-qt = callPackage ../development/libraries/accounts-qt { };
 
+    accounts-qml-module = libsForQt5.callPackage ../development/libraries/accounts-qml-module { };
+
     alkimia = callPackage ../development/libraries/alkimia { };
 
     fcitx-qt5 = callPackage ../tools/inputmethods/fcitx/fcitx-qt5.nix { };
