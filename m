From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] bemenu: init at 2017-02-14
Date: Sun, 03 Dec 2017 20:37:54 +0000
Message-ID: <32285.patch.e34240a8d43f@nixpkgs.nixlore.dev>
In-Reply-To: <32285@nixpkgs.nixlore.dev>
References: <32285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285/commits/e34240a8d43f123333b579ed7650e14e193536d2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bemenu/default.nix     | 27 +++++++++++++++++++
 .../window-managers/orbment/default.nix       | 12 +++++++--
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/bemenu/default.nix

diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
new file mode 100644
index 000000000000..a708ad08afaf
--- /dev/null
+++ b/pkgs/applications/misc/bemenu/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig
+, pango, wayland, libxkbcommon }:
+
+stdenv.mkDerivation rec {
+  name = "bemenu-2017-02-14";
+
+  src = fetchFromGitHub {
+    owner = "Cloudef";
+    repo = "bemenu";
+    rev = "d6261274cf0b3aa51ce8ea7418a79495b20ad558";
+    sha256 = "08bc623y5yjbz7q83lhl6rb0xs6ji17z79c260bx0fgin8sfj5x8";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  buildInputs = [ pango wayland libxkbcommon ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A dynamic menu library and client program inspired by dmenu";
+    homepage = src.meta.homepage;
+    license = with licenses; [ gpl3 lgpl3 ];
+    maintainers = with maintainers; [ gnidorah ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/window-managers/orbment/default.nix b/pkgs/applications/window-managers/orbment/default.nix
index 8071bc4bb426..7b192d228cd0 100644
--- a/pkgs/applications/window-managers/orbment/default.nix
+++ b/pkgs/applications/window-managers/orbment/default.nix
@@ -1,6 +1,7 @@
-{ lib, stdenv, fetchgit, cmake, pkgconfig
+{ lib, stdenv, fetchgit, cmake, pkgconfig, makeWrapper
 , wlc, dbus_libs, wayland, libxkbcommon, pixman, libinput, udev, zlib, libpng
 , libdrm, libX11
+, bemenu, westonLite
 }:
 
 stdenv.mkDerivation rec {
@@ -14,13 +15,20 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake pkgconfig ];
+  nativeBuildInputs = [ cmake pkgconfig makeWrapper ];
 
   buildInputs = [
     wlc dbus_libs wayland libxkbcommon pixman libinput udev zlib libpng libX11
     libdrm
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/orbment \
+      --prefix PATH : "${stdenv.lib.makeBinPath [ bemenu westonLite ]}"
+  '';
+
+  enableParallelBuilding = true;
+
   meta = {
     description = "Modular Wayland compositor";
     homepage    = src.url;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1a1a9db7cfc..099faba95146 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14114,6 +14114,8 @@ with pkgs;
     guile = guile_1_8;
   };
 
+  bemenu = callPackage ../applications/misc/bemenu { };
+
   bevelbar = callPackage ../applications/window-managers/bevelbar { };
 
   bibletime = callPackage ../applications/misc/bibletime { };
