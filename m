From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lximage-qt: init at 0.5.0
Date: Sat, 08 Oct 2016 13:43:42 +0000
Message-ID: <19358.patch.22b86a875329@nixpkgs.nixlore.dev>
In-Reply-To: <19358@nixpkgs.nixlore.dev>
References: <19358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19358/commits/22b86a87532940bf04142c0974b78c6f99f284f4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/lxqt.nix    |  1 +
 pkgs/desktops/lxqt/default.nix                |  1 +
 .../lxqt/optional/lximage-qt/default.nix      | 43 +++++++++++++++++++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/desktops/lxqt/optional/lximage-qt/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 810b0125a22d..ed05882f4c02 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -42,6 +42,7 @@ in
       pkgs.lxqt.liblxqt
       pkgs.lxqt.libqtxdg
       pkgs.lxqt.libsysstat
+      pkgs.lxqt.lximage-qt
       pkgs.lxqt.lxqt-about
       pkgs.lxqt.lxqt-admin
       pkgs.lxqt.lxqt-common
diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index 2ef49ff2e4ed..82fc639af2d3 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -58,6 +58,7 @@ let
     qterminal = callPackage ./optional/qterminal { };
     compton-conf = callPackage ./optional/compton-conf { };
     obconf-qt = callPackage ./optional/obconf-qt { };
+    lximage-qt = callPackage ./optional/lximage-qt { };
    
   };
 
diff --git a/pkgs/desktops/lxqt/optional/lximage-qt/default.nix b/pkgs/desktops/lxqt/optional/lximage-qt/default.nix
new file mode 100644
index 000000000000..ac7055924c42
--- /dev/null
+++ b/pkgs/desktops/lxqt/optional/lximage-qt/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, qt5, kde5, xorg, lxqt,
+ libfm, menu-cache, libexif }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "lximage-qt";
+  version = "0.5.0";
+
+  srcs = fetchFromGitHub {
+    owner = "lxde";
+    repo = pname;
+    rev = version;
+    sha256 = "0c5s0c2y73hp7mcxwg31bpn0kmjyhv519d0dxzp3na56n0xk9vl0";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qttools
+    qt5.qtx11extras
+    qt5.qtsvg
+    kde5.kwindowsystem
+    lxqt.liblxqt
+    lxqt.libqtxdg
+    lxqt.libfm-qt
+    xorg.libpthreadstubs
+    xorg.libXdmcp
+    libfm
+    menu-cache
+    libexif
+  ];
+
+  cmakeFlags = [ "-DPULL_TRANSLATIONS=NO" ];
+
+  meta = with stdenv.lib; {
+    description = "The image viewer and screenshot tool for lxqt";
+    homepage = https://github.com/lxde/lximage-qt;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ romildo ];
+    platforms = with platforms; unix;
+  };
+}
