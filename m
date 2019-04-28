From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] trace-cmd: 2.8-c8d9e1a -> 2.8-0c957d2
Date: Sun, 28 Apr 2019 11:02:05 +0000
Message-ID: <60367.patch.d1466e7006fa@nixpkgs.nixlore.dev>
In-Reply-To: <60367@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367/commits/d1466e7006fa5eedbdbf04040714c8663c8dafd9
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-kernel-shark-CMakeLists.txt.patch     | 32 -------------------
 .../linux/trace-cmd/kernelshark.nix           |  3 --
 pkgs/os-specific/linux/trace-cmd/src.nix      |  4 +--
 3 files changed, 2 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/trace-cmd/fix-kernel-shark-CMakeLists.txt.patch

diff --git a/pkgs/os-specific/linux/trace-cmd/fix-kernel-shark-CMakeLists.txt.patch b/pkgs/os-specific/linux/trace-cmd/fix-kernel-shark-CMakeLists.txt.patch
deleted file mode 100644
index 249df0352045..000000000000
--- a/pkgs/os-specific/linux/trace-cmd/fix-kernel-shark-CMakeLists.txt.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/kernel-shark/build/ks.desktop.cmake b/kernel-shark/build/ks.desktop.cmake
-index 10e3610..ba29ced 100644
---- a/kernel-shark/build/ks.desktop.cmake
-+++ b/kernel-shark/build/ks.desktop.cmake
-@@ -5,6 +5,6 @@ Name=Kernel Shark
- GenericName=Kernel Shark
- Comment=
- Exec=@_INSTALL_PREFIX@/bin/kernelshark
--Icon=@KS_DIR@/icons/ksharkicon.png
-+Icon=@_INSTALL_PREFIX@/share/icons/kernelshark/ksharkicon.png
- Categories=System;
- Terminal=false
-diff --git a/kernel-shark/src/CMakeLists.txt b/kernel-shark/src/CMakeLists.txt
-index b7dbd7e..be633ce 100644
---- a/kernel-shark/src/CMakeLists.txt
-+++ b/kernel-shark/src/CMakeLists.txt
-@@ -82,10 +82,13 @@ if (Qt5Widgets_FOUND AND Qt5Network_FOUND)
-             LIBRARY DESTINATION ${_INSTALL_PREFIX}/lib/kshark/)
- 
-     install(FILES "${KS_DIR}/kernelshark.desktop"
--            DESTINATION /usr/share/applications/)
-+            DESTINATION ${_INSTALL_PREFIX}/share/applications/)
-+
-+    install(FILES "${KS_DIR}/icons/ksharkicon.png"
-+            DESTINATION ${_INSTALL_PREFIX}/share/icons/kernelshark)
- 
-     install(FILES "${KS_DIR}/org.freedesktop.kshark-record.policy"
--            DESTINATION /usr/share/polkit-1/actions/)
-+            DESTINATION ${_INSTALL_PREFIX}/share/polkit-1/actions/)
- 
-     install(PROGRAMS "${KS_DIR}/bin/kshark-su-record"
-             DESTINATION ${_INSTALL_PREFIX}/bin/)
diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
index e583f636387c..f634746662d9 100644
--- a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
+++ b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
@@ -10,9 +10,6 @@ in mkDerivation rec {
 
   sourceRoot = "trace-cmd-${shortRev}/kernel-shark";
 
-  patches = [ ./fix-kernel-shark-CMakeLists.txt.patch ];
-  patchFlags = [ "-p2" ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ qtbase json_c mesa_glu freeglut ];
diff --git a/pkgs/os-specific/linux/trace-cmd/src.nix b/pkgs/os-specific/linux/trace-cmd/src.nix
index d75063b97658..ea239219360e 100644
--- a/pkgs/os-specific/linux/trace-cmd/src.nix
+++ b/pkgs/os-specific/linux/trace-cmd/src.nix
@@ -1,5 +1,5 @@
 {
   url    = "git://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git/";
-  rev    = "c8d9e1a82e75ae0d35d8ca2800ef6c65be3ac4e5";
-  sha256 = "0ask7sdmlpffcfbzg3g68bqx8gy7qbk2h0faw8ksbw7p8cf5mnhd";
+  rev    = "0c957d2d85787350083ac990b35428e665f392a5";
+  sha256 = "1b1d8k5qazm7x6vcprvl9hwsw3kk44pv8wcbgny53rniv7vv22ia";
 }
