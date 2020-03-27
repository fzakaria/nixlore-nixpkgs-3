From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libinputsynth: init at 0.14.0
Date: Fri, 27 Mar 2020 20:48:54 +0000
Message-ID: <83527.patch.aadf524b07e8@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527/commits/aadf524b07e8b043c9b1caa94356cd183b961dcf
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libinputsynth/0001-fix-xdo.patch          | 25 +++++++++++
 .../libraries/libinputsynth/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/libraries/libinputsynth/0001-fix-xdo.patch
 create mode 100644 pkgs/development/libraries/libinputsynth/default.nix

diff --git a/pkgs/development/libraries/libinputsynth/0001-fix-xdo.patch b/pkgs/development/libraries/libinputsynth/0001-fix-xdo.patch
new file mode 100644
index 000000000000..a7a1aee62b9d
--- /dev/null
+++ b/pkgs/development/libraries/libinputsynth/0001-fix-xdo.patch
@@ -0,0 +1,25 @@
+From e14343d38c8c61ea3cbcf6a241cf8544fa01ba42 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Fri, 27 Mar 2020 22:13:35 +0100
+Subject: [PATCH] fix: xdo
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index b837c2b..a5ef430 100644
+--- a/meson.build
++++ b/meson.build
+@@ -55,7 +55,7 @@ xtst_dep = dependency('xtst', required : false)
+ xi_dep = dependency('xi', required : false)
+ 
+ cc = meson.get_compiler('c')
+-xdo_lib = cc.find_library('xdo', dirs : ['/usr/lib'], required : true)
++xdo_lib = cc.find_library('xdo', required : true)
+ 
+ libmutter_dep = dependency('libmutter-3', required: false)
+ mutter_clutter_dep = dependency('mutter-clutter-3', required : false)
+-- 
+2.25.1
+
diff --git a/pkgs/development/libraries/libinputsynth/default.nix b/pkgs/development/libraries/libinputsynth/default.nix
new file mode 100644
index 000000000000..89af392d4bfd
--- /dev/null
+++ b/pkgs/development/libraries/libinputsynth/default.nix
@@ -0,0 +1,45 @@
+{ fetchgit
+, stdenv
+, meson
+, ninja
+, cmake
+, pkgconfig
+, gobject-introspection
+, gtk3
+, glib
+, xorg
+, xdotool
+, xrdesktop
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libinputsynth";
+  version = xrdesktop.version;
+  
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/xrdesktop/libinputsynth.git";
+    rev = version;
+    sha256 = "0j6nxg6581c1s0dhl5d67dk7i8jrafmk829vp43j03ny5aajw8qy";
+  };
+  
+  patches = [
+    ./0001-fix-xdo.patch
+  ];
+  
+  propagatedBuildInputs = [
+    gtk3
+    glib
+    xorg.libXtst
+    xorg.libX11
+    xorg.libXi
+    xdotool
+  ];
+  
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkgconfig
+    gobject-introspection
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5350f2463bfa..f8afbb853799 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13080,6 +13080,8 @@ in
     graphviz = graphviz-nox;
   };
 
+  libinputsynth = callPackage ../development/libraries/libinputsynth { };
+
   libinput-gestures = callPackage ../tools/inputmethods/libinput-gestures {};
 
   libinstpatch = callPackage ../development/libraries/audio/libinstpatch { };
