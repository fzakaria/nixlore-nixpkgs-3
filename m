From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlipper: init at 2016-09-26
Date: Sat, 15 Oct 2016 10:47:49 +0000
Message-ID: <19575.patch.0efba3b99c28@nixpkgs.nixlore.dev>
In-Reply-To: <19575@nixpkgs.nixlore.dev>
References: <19575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19575/commits/0efba3b99c28ef77f082b3378f03d264ebb0ab63
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/lxqt.nix    |  1 +
 pkgs/desktops/lxqt/default.nix                |  1 +
 .../lxqt/optional/qlipper/default.nix         | 26 +++++++++++++++++++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/desktops/lxqt/optional/qlipper/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 6ddcf4cd8310..d13b7352c95e 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -61,6 +61,7 @@ in
       pkgs.lxqt.obconf-qt
       pkgs.lxqt.pavucontrol-qt
       pkgs.lxqt.pcmanfm-qt
+      pkgs.lxqt.qlipper
       pkgs.lxqt.qps
       pkgs.lxqt.qterminal
       pkgs.lxqt.qtermwidget
diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index 1de0ecf448a8..76cde64494a3 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -61,6 +61,7 @@ let
     lximage-qt = callPackage ./optional/lximage-qt { };
     qps = callPackage ./optional/qps { };
     screengrab = callPackage ./optional/screengrab { };
+    qlipper = callPackage ./optional/qlipper { };
 
   };
 
diff --git a/pkgs/desktops/lxqt/optional/qlipper/default.nix b/pkgs/desktops/lxqt/optional/qlipper/default.nix
new file mode 100644
index 000000000000..551259ac3a05
--- /dev/null
+++ b/pkgs/desktops/lxqt/optional/qlipper/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub, cmake, qt5 }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "qlipper";
+  version = "2016-09-26";
+
+  srcs = fetchFromGitHub {
+    owner = "pvanek";
+    repo = pname;
+    rev = "48754f28fe1050df58f2d9f7cd2becc019e2f486";
+    sha256 = "0s35c08rlfnhp6j1hx5f19034q84ac56cs90wcb3p4spavdnzy2k";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ qt5.qtbase qt5.qttools ];
+
+  meta = with stdenv.lib; {
+    description = "Cross-platform clipboard history applet";
+    homepage = https://github.com/pvanek/qlipper;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ romildo ];
+    platforms = with platforms; unix;
+  };
+}
