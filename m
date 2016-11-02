From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samsung-unified-linux-driver_1_00_37: fix build failing due to upstream change in 'cups'
Date: Wed, 02 Nov 2016 14:51:14 +0000
Message-ID: <20092.patch.9f4114a7402c@nixpkgs.nixlore.dev>
In-Reply-To: <20092@nixpkgs.nixlore.dev>
References: <20092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20092/commits/9f4114a7402cd1a761b8b6a267c7cb1641668002
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit should fix the package building to build due to https://github.com/NixOS/nixpkgs/issues/16238

Printing tested on M2875FD and M2675FN models. Scanning not tested yet due to lack of access of Samsung scanning devices.

All work in this commit is attributed to @jokogr. Content of this commit is basically copied+pasted from https://github.com/jokogr/nixpkgs/commit/c41e771a388dca6cb5f15edab2fd36fd6f96c8a8
---
 pkgs/misc/cups/drivers/samsung/default.nix | 71 +++++++++++++---------
 1 file changed, 41 insertions(+), 30 deletions(-)

diff --git a/pkgs/misc/cups/drivers/samsung/default.nix b/pkgs/misc/cups/drivers/samsung/default.nix
index 5f870bf92174..8ef788df66fb 100644
--- a/pkgs/misc/cups/drivers/samsung/default.nix
+++ b/pkgs/misc/cups/drivers/samsung/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, patchelf, cups, libusb, libxml2 }:
+{ stdenv, fetchurl, glibc, cups, libusb, ghostscript }:
 
 let
 
@@ -15,45 +15,33 @@ in stdenv.mkDerivation rec {
     url = "http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${version}.tar.gz";
   };
 
-  nativeBuildInputs = [ patchelf ];
+  buildInputs = [
+    cups
+    libusb
+  ];
 
-  phases = [ "unpackPhase" "installPhase" ];
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 
   installPhase = ''
-    my_patchelf() {
-      opts=(); while [[ "$1" != - ]]; do opts+=( "$1" ); shift; done; shift
-      for binary in "$@"; do
-        echo "Patching ELF file: $binary"
-	patchelf "''${opts[@]}" $binary
-        ldd $binary | grep "not found" && exit 1
-      done; true
-    }
-
-    my_patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      --set-rpath ${cups.out}/lib:$(cat $NIX_CC/nix-support/orig-cc)/lib:${stdenv.glibc}/lib \
-      - ${arch}/{pstosecps,rastertospl,smfpnetdiscovery}
+
+    mkdir -p $out/bin
+    cp -R ${arch}/{gettext,pstosecps,rastertospl,smfpnetdiscovery,usbresetter} $out/bin
 
     mkdir -p $out/etc/sane.d/dll.d/
     install -m644 noarch/etc/smfp.conf $out/etc/sane.d
-    echo smfp >> $out/etc/sane.d/dll.d/smfp-scanner
+    echo smfp >> $out/etc/sane.d/dll.d/smfp-scanner.conf
 
     mkdir -p $out/lib
-    my_patchelf \
-      --set-rpath $(cat $NIX_CC/nix-support/orig-cc)/lib:${stdenv.glibc}/lib \
-      - ${arch}/libscmssc.so*
     install -m755 ${arch}/libscmssc.so* $out/lib
 
     mkdir -p $out/lib/cups/backend
-    install -m755 ${arch}/smfpnetdiscovery $out/lib/cups/backend
+    ln -s $out/bin/smfpnetdiscovery $out/lib/cups/backend
 
     mkdir -p $out/lib/cups/filter
-    install -m755 ${arch}/{pstosecps,rastertospl} $out/lib/cups/filter
+    ln -s $out/bin/{pstosecps,rastertospl} $out/lib/cups/filter
+    ln -s $ghostscript/bin/gs $out/lib/cups/filter
 
     mkdir -p $out/lib/sane
-    my_patchelf \
-      --set-rpath $(cat $NIX_CC/nix-support/orig-cc)/lib:${stdenv.lib.makeLibraryPath [ stdenv.glibc libusb libxml2 ] } \
-      - ${arch}/libsane-smfp.so*
     install -m755 ${arch}/libsane-smfp.so* $out/lib/sane
     ln -s libsane-smfp.so.1.0.1 $out/lib/sane/libsane-smfp.so.1
     ln -s libsane-smfp.so.1     $out/lib/sane/libsane-smfp.so
@@ -66,16 +54,39 @@ in stdenv.mkDerivation rec {
       . noarch/package_utils
       . noarch/scanner-script.pkg
       fill_full_template noarch/etc/smfp.rules.in $out/lib/udev/rules.d/60_smfp_samsung.rules
+      chmod -x $out/lib/udev/rules.d/60_smfp_samsung.rules
     )
 
-    mkdir -p $out/share/ppd
-    gzip -9 noarch/share/ppd/*.ppd
-    cp -R noarch/share/ppd $out/share/ppd/suld
-
-    cp -R noarch/share/locale $out/share
+    mkdir -p $out/share
+    cp -R noarch/share/* $out/share
+    gzip -9 $out/share/ppd/*.ppd
     rm -r $out/share/locale/*/*/install.mo
+
+    mkdir -p $out/share/cups
+    cd $out/share/cups
+    ln -s ../ppd .
+    ln -s ppd model
   '';
 
+  preFixup = ''
+
+  for bin in $out/bin/*; do
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$bin"
+    patchelf --set-rpath "$out/lib:${cups.out}/lib" "$bin"
+  done
+
+  patchelf --set-rpath "$out/lib:${cups.out}/lib" "$out/lib/libscmssc.so"
+
+  ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
+
+  '';
+
+  # all binaries are already stripped
+  dontStrip = true;
+
+  # we did this in prefixup already
+  dontPatchELF = true;
+
   meta = with stdenv.lib; {
     description = "Unified Linux Driver for Samsung printers and scanners";
     homepage = http://www.bchemnet.com/suldr;
