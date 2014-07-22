From: "Andrew Morsillo" <andrew@peeramid.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add evemu tool to emulate and record input device event data
Date: Tue, 22 Jul 2014 16:05:28 +0000
Message-ID: <3343.patch.0165babef935@nixpkgs.nixlore.dev>
In-Reply-To: <3343@nixpkgs.nixlore.dev>
References: <3343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3343/commits/0165babef935e3f9ba7507374cdabb5a824f3398
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libevdev/default.nix            | 20 +++++++++++++
 pkgs/tools/system/evemu/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/libevdev/default.nix
 create mode 100644 pkgs/tools/system/evemu/default.nix

diff --git a/pkgs/development/libraries/libevdev/default.nix b/pkgs/development/libraries/libevdev/default.nix
new file mode 100644
index 000000000000..4cc52bb20391
--- /dev/null
+++ b/pkgs/development/libraries/libevdev/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, python }:
+stdenv.mkDerivation rec {
+  version = "1.2"; 
+  name = "libevdev-${version}";
+
+  src = fetchurl {
+    url = "http://www.freedesktop.org/software/libevdev/libevdev-${version}.tar.xz";
+    sha256 = "0h54ym5rsmicl4gx7gcdaifpyndakbl38c5dcxgr27f0cy0635a1";
+  };
+
+  buildInputs = [ python ];
+
+  meta = {
+    homepage = http://www.freedesktop.org/software/libevdev/doc/latest/index.html; 
+    description = "libevdev is a wrapper library for evdev devices";
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.linux;
+    maintainer = with stdenv.lib.maintainers; [ amorsillo ];
+  };
+}
diff --git a/pkgs/tools/system/evemu/default.nix b/pkgs/tools/system/evemu/default.nix
new file mode 100644
index 000000000000..ea53a0d422f6
--- /dev/null
+++ b/pkgs/tools/system/evemu/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, automake, autoconf, libtool, pkgconfig, pythonPackages, libevdev, linuxHeaders }:
+stdenv.mkDerivation rec {
+  name = "evemu";
+
+  src = fetchgit {
+    url = git://git.freedesktop.org/git/evemu;
+    rev = "81ef21d31ec0f5a4208e77d85989d6588be3c4c1";
+    sha256 = "1509b524a2483054a45698c485968094dd8c0f857bba7333449e9d05acbfbd2c";
+  };
+
+  buildInputs = [ automake autoconf libtool pkgconfig pythonPackages.python pythonPackages.evdev libevdev ];
+
+  preConfigure = ''
+    ./autogen.sh --prefix=$out
+  '';
+
+  postPatch = ''
+    substituteInPlace src/make-event-names.py --replace "/usr/include/linux/input.h" "${linuxHeaders}/include/linux/input.h"
+  '';
+
+  meta = {
+    description = "evemu records and replays device descriptions and events to emulate input devices through the kernel's input system";
+    homepage = http://www.freedesktop.org/wiki/Evemu/;
+    repositories.git = git://git.freedesktop.org/git/evemu;
+    license = stdenv.lib.licenses.gpl2;
+    maintainer = with stdenv.lib.maintainers; [ amorsillo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1dfc9416ebe5..edac4ef03623 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -950,6 +950,8 @@ let
 
   efivar = callPackage ../tools/system/efivar { };
 
+  evemu = callPackage ../tools/system/evemu { };
+
   elasticsearch = callPackage ../servers/search/elasticsearch { };
 
   enblendenfuse = callPackage ../tools/graphics/enblend-enfuse {
@@ -1403,6 +1405,8 @@ let
 
   libestr = callPackage ../development/libraries/libestr { };
 
+  libevdev = callPackage ../development/libraries/libevdev { };
+
   liboauth = callPackage ../development/libraries/liboauth { };
 
   libtirpc = callPackage ../development/libraries/ti-rpc { };
