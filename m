From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add guvcview package
Date: Thu, 06 Feb 2014 22:10:11 +0000
Message-ID: <1697.patch.cde66f9b2466@nixpkgs.nixlore.dev>
In-Reply-To: <1697@nixpkgs.nixlore.dev>
References: <1697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1697/commits/cde66f9b2466cb4a87c3a11000e06d4215562747
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/guvcview/default.nix | 22 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/linux/guvcview/default.nix

diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
new file mode 100644
index 000000000000..728f67d8792c
--- /dev/null
+++ b/pkgs/os-specific/linux/guvcview/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchgit, intltool, autoreconfHook, gettext, pkgconfig,
+  gtk3, portaudio, libpng, SDL, ffmpeg, udev, libusb1, libv4l, alsaLib }:
+stdenv.mkDerivation {
+  name = "guvcview";
+  src = fetchgit {
+    url = "git://git.code.sf.net/p/guvcview/git-master";
+    rev = "ab84b0b1ed358f0504e1218a0ef792a02b307af8";
+  };
+
+  buildInputs = [ autoreconfHook gtk3 intltool pkgconfig 
+                  SDL portaudio ffmpeg ffmpeg udev libusb1 libv4l alsaLib ];
+  preConfigure = ''
+    ./bootstrap.sh
+  '';
+
+  meta = {
+    description = "A simple interface for devices supported by the linux UVC driver";
+    homepage = http://guvcview.sourceforge.net;
+    maintainers = [ stdenv.lib.maintainers.coconnor ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59e3334e121b..71507fa6a165 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8093,6 +8093,8 @@ let
 
   gv = callPackage ../applications/misc/gv { };
 
+  guvcview = callPackage ../os-specific/linux/guvcview { };
+
   hello = callPackage ../applications/misc/hello/ex-2 { };
 
   herbstluftwm = callPackage ../applications/window-managers/herbstluftwm { };
