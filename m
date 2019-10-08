From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] signond: init at 8.60
Date: Tue, 08 Oct 2019 15:30:28 +0000
Message-ID: <70754.patch.c39bbf4d3403@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/c39bbf4d3403985361634cf8b27623780ce86307
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add signong binary in order to use online accounts integration in the future
---
 .../development/libraries/signond/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/libraries/signond/default.nix

diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
new file mode 100644
index 000000000000..e5d92a26c8a3
--- /dev/null
+++ b/pkgs/development/libraries/signond/default.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  qt5,
+  fetchFromGitLab,
+  pkgconfig,
+  qtbase,
+  qttools,
+  libproxy,
+  libsignon-glib,
+  qmake,
+  doxygen,
+  graphviz
+}:
+
+qt5.mkDerivation rec {
+
+  pname = "signond";
+  version = "8.60";
+
+  src = fetchFromGitLab {
+    repo = "signond";
+    owner = "accounts-sso";
+    rev = "VERSION_${version}";
+    sha256 = "0bpjcpp3qsf44m5bd4zz8p78pgb0mdsxzmky7wl93dzfblkmwnm4";
+  };
+
+  nativeBuildInputs = [
+    doxygen
+    pkgconfig
+    qmake
+  ];
+
+  buildInputs = [
+    qtbase
+    qttools
+    graphviz
+    libproxy
+    libsignon-glib
+  ];
+
+  preConfigure = ''
+    # don't install example plugin
+    sed -e "/example/d" -i src/plugins/plugins.pro
+    #disable tests
+    sed -i -e '/^SUBDIRS/s/tests//' signon.pro
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A D-Bus service which performs user authentication on behalf of its clients.";
+    homepage = "https://gitlab.com/accounts-sso/signond";
+    platforms = platforms.linux;
+    license = with licenses; [ lgpl21 ];
+
+    maintainers = [ maintainers.konstantsky ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b20daa29db02..739e1be87788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14134,6 +14134,8 @@ in
       suffix = "qt5";
     };
 
+    signond = libsForQt5.callPackage ../development/libraries/signond { };
+
     qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
 
     qmltermwidget = callPackage ../development/libraries/qmltermwidget {
