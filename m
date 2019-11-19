From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkcut: init at 2.1.0
Date: Tue, 19 Nov 2019 21:55:15 +0000
Message-ID: <73784.patch.4b9fbae73884@nixpkgs.nixlore.dev>
In-Reply-To: <73784@nixpkgs.nixlore.dev>
References: <73784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73784/commits/4b9fbae73884db51cfd342c17bc97ba80d3e9220
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 pkgs/applications/misc/inkcut/default.nix     | 44 +++++++++++++++++++
 .../python-modules/enaml/default.nix          | 32 ++++++++++++++
 .../python-modules/enamlx/default.nix         | 34 ++++++++++++++
 .../python-modules/qt-reactor/default.nix     | 31 +++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  6 +++
 7 files changed, 154 insertions(+)
 create mode 100644 pkgs/applications/misc/inkcut/default.nix
 create mode 100644 pkgs/development/python-modules/enaml/default.nix
 create mode 100644 pkgs/development/python-modules/enamlx/default.nix
 create mode 100644 pkgs/development/python-modules/qt-reactor/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ec32d55315ee..e029716e1839 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5453,6 +5453,11 @@
       fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97";
     }];
   };
+  raboof = {
+    email = "arnout@bzzt.net";
+    github = "raboof";
+    name = "Arnout Engelen";
+  };
   rafaelgg = {
     email = "rafael.garcia.gallego@gmail.com";
     github = "rafaelgg";
diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
new file mode 100644
index 000000000000..acd32d87e006
--- /dev/null
+++ b/pkgs/applications/misc/inkcut/default.nix
@@ -0,0 +1,44 @@
+{ lib, python3Packages, fetchFromGitHub, wrapQtAppsHook }:
+
+with python3Packages;
+
+buildPythonApplication rec {
+  pname = "inkcut";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0g2vix80rvk3xh90vh7r5mw4nyja2z9fy8x0g72mgjbk6l6afs5x";
+  };
+
+  nativeBuildInputs = [ wrapQtAppsHook ];
+
+  propagatedBuildInputs = [
+    enamlx
+    twisted
+    lxml
+    qt-reactor
+    jsonpickle
+    pyserial
+    pycups
+    qtconsole
+    pyqt5
+  ];
+
+  # QtApplication.instance() does not work during tests?
+  doCheck = false;
+
+  postFixup = ''
+    wrapQtApp $out/bin/inkcut
+  '';
+
+
+  meta = with lib; {
+    homepage = https://www.codelv.com/projects/inkcut/;
+    description = "Control 2D plotters, cutters, engravers, and CNC machines";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
new file mode 100644
index 000000000000..88b488bbd720
--- /dev/null
+++ b/pkgs/development/python-modules/enaml/default.nix
@@ -0,0 +1,32 @@
+{ 
+  lib, buildPythonPackage, fetchFromGitHub,
+  atom, ply, kiwisolver, qtpy, sip
+}:
+
+buildPythonPackage rec {
+  pname = "enaml";
+  version = "0.10.4";
+
+  src = fetchFromGitHub {
+    owner = "nucleic";
+    repo = pname;
+    rev = version;
+    sha256 = "0xvzllkfgcqrq6c01lc1kjxc14457kim5iqv429qhk7ycvffnq0b";
+  };
+
+  # Of course it would be better to run the tests,
+  # but it runs into a syntax error in byteplay2.py
+  # (even though testing on python3...)
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    atom ply kiwisolver qtpy sip
+  ];
+
+  meta = with lib; {
+    homepage = https://github.com/frmdstryr/enaml;
+    description = "Declarative User Interfaces for Python";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/development/python-modules/enamlx/default.nix b/pkgs/development/python-modules/enamlx/default.nix
new file mode 100644
index 000000000000..694e7dbc2ae9
--- /dev/null
+++ b/pkgs/development/python-modules/enamlx/default.nix
@@ -0,0 +1,34 @@
+{
+  lib, buildPythonPackage, fetchFromGitHub,
+  enaml, pyqtgraph, pythonocc-core
+}:
+
+buildPythonPackage rec {
+  pname = "enamlx";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "frmdstryr";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0yh7bw9ibk758bym5w2wk7sifghf1hkxa8sd719q8nsz279cpfc0";
+  };
+
+  propagatedBuildInputs = [
+    enaml
+    # Until https://github.com/inkcut/inkcut/issues/105 perhaps
+    pyqtgraph
+    pythonocc-core
+  ];
+
+  # qt_occ_viewer test requires enaml.qt.QtOpenGL which got dropped somewhere
+  # between enaml 0.9.0 and 0.10.0
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = https://github.com/frmdstryr/enamlx;
+    description = "Additional Qt Widgets for Enaml";
+    license = licenses.mit;
+    maintainers = with maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/development/python-modules/qt-reactor/default.nix b/pkgs/development/python-modules/qt-reactor/default.nix
new file mode 100644
index 000000000000..169b56ae4cff
--- /dev/null
+++ b/pkgs/development/python-modules/qt-reactor/default.nix
@@ -0,0 +1,31 @@
+{
+  lib, buildPythonPackage, fetchFromGitHub,
+  twisted, qtpy, pyqt5
+}:
+
+buildPythonPackage rec {
+  pname = "qt-reactor";
+  version = "364b3f561fb0d4d3938404d869baa4db7a982bf0";
+
+  src = fetchFromGitHub {
+    owner = "frmdstryr";
+    repo = pname;
+    rev = version;
+    sha256 = "1nb5iwg0nfz86shw28a2kj5pyhd4jvvxhf73fhnfbl8scgnvjv9h";
+  };
+
+  propagatedBuildInputs = [
+    twisted qtpy
+  ];
+
+  checkInputs = [
+    pyqt5
+  ];
+
+  meta = with lib; {
+    homepage = https://github.com/frmdstryr/qt-reactor;
+    description = "Twisted and PyQt5 eventloop integration";
+    license = licenses.mit;
+    maintainers = with maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0be07adc109f..d0ba97951d36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19400,6 +19400,8 @@ in
 
   inherit (nodePackages) imapnotify;
 
+  inkcut = libsForQt5.callPackage ../applications/misc/inkcut { };
+
   img2pdf = callPackage ../applications/misc/img2pdf { };
 
   imgcat = callPackage ../applications/graphics/imgcat { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f61ca230c075..6e26ca2eed76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1962,6 +1962,10 @@ in {
 
   envs = callPackage ../development/python-modules/envs { };
 
+  enaml = callPackage ../development/python-modules/enaml { };
+
+  enamlx = callPackage ../development/python-modules/enamlx { };
+
   eth-hash = callPackage ../development/python-modules/eth-hash { };
 
   eth-typing = callPackage ../development/python-modules/eth-typing { };
@@ -4848,6 +4852,8 @@ in {
 
   qtpy = callPackage ../development/python-modules/qtpy { };
 
+  qt-reactor = callPackage ../development/python-modules/qt-reactor { };
+
   quantities = callPackage ../development/python-modules/quantities { };
 
   qutip = callPackage ../development/python-modules/qutip { };
