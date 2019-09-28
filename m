From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagescan: init at 3.59.2
Date: Sat, 28 Sep 2019 18:58:06 +0000
Message-ID: <69894.patch.de9bbc889964@nixpkgs.nixlore.dev>
In-Reply-To: <69894@nixpkgs.nixlore.dev>
References: <69894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69894/commits/de9bbc8899645dd36452dcf6c73ea63e4fab4db7
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/imagescan/default.nix | 51 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/misc/drivers/imagescan/default.nix

diff --git a/pkgs/misc/drivers/imagescan/default.nix b/pkgs/misc/drivers/imagescan/default.nix
new file mode 100644
index 000000000000..1a5c87af38c2
--- /dev/null
+++ b/pkgs/misc/drivers/imagescan/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchFromGitLab, pkgconfig, patchelf, boost, udev, libusb, imagemagick
+, sane-backends, gtkmm2 }:
+
+stdenv.mkDerivation rec {
+  pname = "imagescan";
+  version = "3.59.2";
+
+  src = fetchFromGitLab{
+    owner = "utsushi";
+    repo = pname;
+    rev = version;
+    sha256 = "06gp97dfnf43l6kb988scmm66q9n5rc7ndwv3rykrdpyhy8rbi05";
+  };
+
+  configureFlags = [ 
+    "--with-boost-libdir=${boost}/lib"
+    "--with-sane-confdir=${placeholder "out"}/etc/sane.d"
+    "--with-udev-confdir=${placeholder "out"}/etc/udev"
+    "--with-gtkmm"
+    "--with-jpeg"
+    "--with-magick"
+    "--with-sane"
+    "--with-tiff"
+  ];
+
+  NIX_CFLAGS_COMPILE = [ "-Wno-error=unused-variable" "-Wno-error=parentheses" ];
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ udev libusb.dev boost imagemagick sane-backends gtkmm2 ];
+  enableParallelBuilding = true;
+
+  installFlags = [ "SANE_BACKENDDIR=${placeholder "out"}/lib/sane" ];
+  doInstallCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "A Next Generation Image Acquisition & Epson scanner driver";
+    longDescription = ''
+      This software provides applications to easily turn hard-copy
+      documents and imagery into formats that are more amenable to
+      computer processing.
+
+      Included are a native driver for a number of EPSON scanners
+      and a compatibility driver to interface with software built
+      around the SANE standard.
+    '';
+    homepage = "https://gitlab.com/utsushi/imagescan";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ wucke13 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a078c813f7c0..d4ac680ac6da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23917,6 +23917,8 @@ in
   illum = callPackage ../tools/system/illum { };
 
   image_optim = callPackage ../applications/graphics/image_optim { inherit (nodePackages) svgo; };
+  
+  imagescan = callPackage ../misc/drivers/imagescan { };
 
   # using the new configuration style proposal which is unstable
   jack1 = callPackage ../misc/jackaudio/jack1.nix { };
