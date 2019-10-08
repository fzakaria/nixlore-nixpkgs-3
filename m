From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] signon-plugin-oauth2: init at 0.24
Date: Tue, 08 Oct 2019 15:30:30 +0000
Message-ID: <70754.patch.7986bff1c4a1@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/7986bff1c4a19e923763e783bd31b6d86745a104
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add oauth2 plugin for signond daemon to authenticate via google api
---
 .../libraries/signond/extensions/oauth2.nix   | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/libraries/signond/extensions/oauth2.nix

diff --git a/pkgs/development/libraries/signond/extensions/oauth2.nix b/pkgs/development/libraries/signond/extensions/oauth2.nix
new file mode 100644
index 000000000000..cefcf0696c7b
--- /dev/null
+++ b/pkgs/development/libraries/signond/extensions/oauth2.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  pkgconfig,
+  symlinkJoin,
+  qtbase,
+  qmake,
+  doxygen,
+  signond
+}:
+
+stdenv.mkDerivation rec {
+
+  name = "signon-plugin-oauth2";
+  version = "0.24";
+
+  src = fetchFromGitLab {
+    repo = "signon-plugin-oauth2";
+    owner = "accounts-sso";
+    rev = "VERSION_${version}";
+    sha256 = "1iqq5jbd9inx10n491lgrhv3rkr3iykjyh7ilf0v21zfl4vc6lzl";
+  };
+
+  PKG_CONFIG_PATH="${signond}/lib/pkgconfig";
+
+  preConfigure = ''
+      # Do not install tests and example
+    echo 'INSTALLS =' >> tests/tests.pro
+    echo 'INSTALLS =' >> example/example.pro
+  '';
+  plugin = symlinkJoin {
+    name = "oauth2";
+    paths = [ signond ];
+  };
+
+  nativeBuildInputs = [
+    doxygen
+    pkgconfig
+    qmake
+  ];
+
+  BuildInputs = [
+    signond
+    qtbase
+  ];
+
+  postFixup = ''
+    install -D ./src/lib/signon/liboauth2plugin.so $out/lib/signon/liboauth2plugin.so
+  '';
+
+  outputs = [ "out" "dev" ];
+
+  meta = with stdenv.lib; {
+    description = "This plugin for the Accounts-SSO SignOn daemon handles the OAuth 1.0 and 2.0 authentication protocols";
+    homepage = https://gitlab.com/accounts-sso/signon-plugin-oauth2;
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
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13bac6d79f06..08aac8459209 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14138,6 +14138,8 @@ in
 
     signon-ui = libsForQt5.callPackage ../development/libraries/signon-ui { };
 
+    signon-plugin-oauth2 = libsForQt5.callPackage ../development/libraries/signond/extensions/oauth2.nix { };
+
     qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
 
     qmltermwidget = callPackage ../development/libraries/qmltermwidget {
