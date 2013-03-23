From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Add Weston 1.0.2.
Date: Sat, 23 Mar 2013 20:02:26 +0000
Message-ID: <404.patch.b60d016a0ad5@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404/commits/b60d016a0ad58566381dd331c75a83dd8914fbd0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently doesn't build. I have to further investigate but there seems to be a
missing file from the tarball.
---
 .../window-managers/weston/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/window-managers/weston/default.nix

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
new file mode 100644
index 000000000000..ddc4020d5480
--- /dev/null
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, pkgconfig, wayland, mesa90x, libxkbcommon, pixman
+, cairo, libxcb, libXcursor, x11, udev, libdrm2_4_39, mtdev
+, libjpeg, pam }:
+
+let version = "1.0.2"; in
+
+stdenv.mkDerivation rec {
+  name = "weston-${version}";
+
+  src = fetchurl {
+    url = "http://wayland.freedesktop.org/releases/${name}.tar.xz";
+    sha256 = "1496l8hmpxx7pivdpp14pv0hi30q18dmnaxz471v9jiqsnnrr11k";
+  };
+
+  buildInputs = [ pkgconfig wayland mesa90x libxkbcommon pixman
+    cairo libxcb libXcursor x11 udev libdrm2_4_39 mtdev
+    libjpeg pam ];
+
+  meta = {
+    description = "Reference implementation of a Wayland compositor";
+    homepage = http://wayland.freedesktop.org/;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbee4ceea326..da5f8ad98b84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7969,6 +7969,13 @@ let
 
   weechat = callPackage ../applications/networking/irc/weechat { };
 
+  weston = callPackage ../applications/window-managers/weston {
+    cairo = cairo.override {
+      xcbSupport = true;
+      glSupport = true;
+    };
+  };
+
   wings = callPackage ../applications/graphics/wings { };
 
   wmname = callPackage ../applications/misc/wmname { };
