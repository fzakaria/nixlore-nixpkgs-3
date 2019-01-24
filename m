From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mfc9340cdw{lpr,cupswrapper}: init at 1.1.2-1 and 1.1.4-0
Date: Thu, 24 Jan 2019 11:11:43 +0000
Message-ID: <54533.patch.62bdb6b6339c@nixpkgs.nixlore.dev>
In-Reply-To: <54533@nixpkgs.nixlore.dev>
References: <54533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54533/commits/62bdb6b6339c1cdcca3c7ebd4271e90039777f75
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUPS driver for Brother MFC-9340CDW printer.
---
 .../drivers/mfc9340cdwcupswrapper/default.nix | 55 +++++++++++++++++++
 .../cups/drivers/mfc9340cdwlpr/default.nix    | 39 +++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 3 files changed, 97 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/mfc9340cdwcupswrapper/default.nix
 create mode 100644 pkgs/misc/cups/drivers/mfc9340cdwlpr/default.nix

diff --git a/pkgs/misc/cups/drivers/mfc9340cdwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfc9340cdwcupswrapper/default.nix
new file mode 100644
index 000000000000..3a7f2f00e80e
--- /dev/null
+++ b/pkgs/misc/cups/drivers/mfc9340cdwcupswrapper/default.nix
@@ -0,0 +1,55 @@
+{ coreutils, dpkg, fetchurl, mfc9340cdwlpr, stdenv, perl, gnugrep, gnused, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "mfc9340cdwcupswrapper-${version}";
+  version = "1.1.4-0";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf007029/${name}.i386.deb";
+    sha256 = "0dlwpcmknqf4rndjjg3jh1141x536a71l3i2i8kpyvn7xs4bv8kv";
+  };
+
+  nativeBuildInputs = [ dpkg perl makeWrapper ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+
+    basedir=${mfc9340cdwlpr}/opt/brother/Printers/mfc9340cdw
+    dir=$out/opt/brother/Printers/mfc9340cdw
+
+    orig_filter="$dir/cupswrapper/cupswrappermfc9340cdw"
+    dest_filter="$out/lib/cups/filter/brother_lpdwrapper_mfc9340cdw"
+
+    substituteInPlace $orig_filter \
+      --replace "/opt/brother/Printers/$``{printer_model}``/inf/" "${mfc9340cdwlpr}/opt/brother/Printers/mfc9340cdw/inf/" \
+      --replace "/opt/brother/$``{device_model}``/$``{printer_model}``/lpd/" "${mfc9340cdwlpr}/opt/brother/Printers/mfc9340cdw/lpd/" \
+      --replace "/opt/brother/$``{device_model}``/$``{printer_model}``/cupswrapper/" "$dir/cupswrapper/" \
+      --replace "/opt/brother/$``{device_model}``/$``{printer_model}``/inf/" "$dir/inf/" \
+      --replace "/var/tmp/" "/tmp/" \
+      --replace "/usr/share/" "$out/share/" \
+      --replace "/usr/lib/cups/filter" "$out/lib/cups/filter" \
+      --replace "sleep 2s" "echo sleep 2s" \
+      --replace "lpinfo -v" "true" \
+      --replace "lpadmin -p" "echo lpadmin -p"
+
+    chmod +x $orig_filter
+
+    mkdir -p $out/lib/cups/filter
+    mkdir -p $out/share/cups/model
+
+    bash $orig_filter
+    test -x $dest_filter
+
+    wrapProgram $dest_filter \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils gnugrep gnused ]}
+  '';
+
+  meta = {
+    description = "Brother MFC-9340CDW CUPS wrapper driver";
+    homepage = http://www.brother.com/;
+    license = stdenv.lib.licenses.unfree;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cups/drivers/mfc9340cdwlpr/default.nix b/pkgs/misc/cups/drivers/mfc9340cdwlpr/default.nix
new file mode 100644
index 000000000000..2d04e981d956
--- /dev/null
+++ b/pkgs/misc/cups/drivers/mfc9340cdwlpr/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, cups, dpkg, ghostscript, a2ps, coreutils, gnused, gawk, file, makeWrapper, pkgs }:
+
+stdenv.mkDerivation rec {
+  name = "mfc9340cdwlpr-${version}";
+  version = "1.1.2-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf007027/${name}.i386.deb";
+    sha256 = "1zldpi26n969j5q8z16m8k0wl174cjbfnfra1rl09n8x747h5485";
+  };
+
+  nativeBuildInputs = [ dpkg makeWrapper ];
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+
+    substituteInPlace $out/opt/brother/Printers/mfc9340cdw/lpd/filtermfc9340cdw \
+      --replace /opt "$out/opt" \
+
+    wrapProgram $out/opt/brother/Printers/mfc9340cdw/lpd/filtermfc9340cdw \
+      --prefix PATH ":" ${ stdenv.lib.makeBinPath [ ghostscript a2ps file gnused coreutils ] }
+
+    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/mfc9340cdw/lpd/psconvertij2
+
+    wrapProgram $out/opt/brother/Printers/mfc9340cdw/lpd/psconvertij2 \
+      --prefix PATH ":" ${ stdenv.lib.makeBinPath [ ghostscript gnused coreutils gawk ] }
+
+    patchelf --set-interpreter ${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2 $out/opt/brother/Printers/mfc9340cdw/lpd/brmfc9340cdwfilter
+  '';
+
+  meta = {
+    description = "Brother MFC-9340CDW LPR printer driver";
+    homepage = http://www.brother.com/;
+    license = stdenv.lib.licenses.unfree;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 556dfcf0c040..fbcb5dbfa056 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22865,6 +22865,9 @@ in
   mfcl8690cdwcupswrapper = callPackage ../misc/cups/drivers/mfcl8690cdwcupswrapper { };
   mfcl8690cdwlpr = callPackage ../misc/cups/drivers/mfcl8690cdwlpr { };
 
+  mfc9340cdwcupswrapper = callPackage ../misc/cups/drivers/mfc9340cdwcupswrapper { };
+  mfc9340cdwlpr = callPackage ../misc/cups/drivers/mfc9340cdwlpr { };
+
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
   samsung-unified-linux-driver_4_00_39 = callPackage ../misc/cups/drivers/samsung/4.00.39 { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
