From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] lxqt-common: init at 0.11.0
Date: Mon, 03 Oct 2016 22:26:01 +0000
Message-ID: <19212.patch.74b3da7ce7b2@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212/commits/74b3da7ce7b2a6d94c8234de4ab2038a76f63e98
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lxqt/core/lxqt-common/default.nix         | 41 +++++++++++++++++++
 pkgs/desktops/lxqt/default.nix                |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/desktops/lxqt/core/lxqt-common/default.nix

diff --git a/pkgs/desktops/lxqt/core/lxqt-common/default.nix b/pkgs/desktops/lxqt/core/lxqt-common/default.nix
new file mode 100644
index 000000000000..b8076042a049
--- /dev/null
+++ b/pkgs/desktops/lxqt/core/lxqt-common/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub, cmake, qt5, kde5, lxqt, xorg, hicolor_icon_theme, xmessage }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "lxqt-common";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = pname;
+    rev = version;
+    sha256 = "14nx3zcknwsn713wdnmb2xl15vf21vh13kxscdwmfnd48m5j4m3b";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    qt5.qtx11extras
+    qt5.qttools
+    qt5.qtsvg
+    kde5.kwindowsystem
+    lxqt.liblxqt
+    lxqt.libqtxdg
+    hicolor_icon_theme
+    xmessage
+  ];
+
+  postPatch = lxqt.standardPatch
+  + ''
+    substituteInPlace ./startlxqt.in \
+      --replace xmessage "${xmessage}"/bin/xmessage
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Common files for LXQt";
+    homepage = https://github.com/lxde/lxqt-common;
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ romildo ];
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/desktops/lxqt/default.nix b/pkgs/desktops/lxqt/default.nix
index 8b5348a07045..7fba900ddd3e 100644
--- a/pkgs/desktops/lxqt/default.nix
+++ b/pkgs/desktops/lxqt/default.nix
@@ -35,5 +35,6 @@ let
     libfm-qt = callPackage ./core/libfm-qt { };
     lxqt-about = callPackage ./core/lxqt-about { };
     lxqt-admin = callPackage ./core/lxqt-admin { };
+    lxqt-common = callPackage ./core/lxqt-common { };
 
 in self
