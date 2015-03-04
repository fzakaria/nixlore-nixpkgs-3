From: "Jeroen de Haas" <jeroen@farjmp.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Updated Arduino to 1.6.0
Date: Wed, 04 Mar 2015 16:16:47 +0000
Message-ID: <6657.patch.f1013dd25da6@nixpkgs.nixlore.dev>
In-Reply-To: <6657@nixpkgs.nixlore.dev>
References: <6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6657/commits/f1013dd25da69948005d90f22dd7b78e8897cda7
X-GitHub-Login: dehaas-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arduino/arduino-core/default.nix          | 46 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 35 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
index a751076537a4..4f48509b8d20 100644
--- a/pkgs/development/arduino/arduino-core/default.nix
+++ b/pkgs/development/arduino/arduino-core/default.nix
@@ -1,29 +1,37 @@
-{ stdenv, fetchFromGitHub, jdk, jre, ant, coreutils, gnugrep, file, libusb
-, withGui ? false, gtk2 ? null
+{ stdenv, fetchFromGitHub, jdk, jre, ant, coreutils, gnugrep, file, libusb, unzip,
+  gccRaw, readline, zlib, ncurses, withGui ? false, gtk2 ? null
 }:
 
 assert withGui -> gtk2 != null;
 
 stdenv.mkDerivation rec {
 
-  version = "1.0.6";
+  version = "1.6.0";
   name = "arduino${stdenv.lib.optionalString (withGui == false) "-core"}";
 
   src = fetchFromGitHub {
     owner = "arduino";
     repo = "Arduino";
     rev = "${version}";
-    sha256 = "0nr5b719qi03rcmx6swbhccv6kihxz3b8b6y46bc2j348rja5332";
+    sha256 = "1ycbcr16c53lrvqs9yksn80939ivfai28cxd1b29s61fv3xn7ccm";
   };
 
-  buildInputs = [ jdk ant file ];
+  buildInputs = [ jdk ant file unzip ];
 
   buildPhase = ''
-    cd ./core && ant 
-    cd ../build && ant 
+    cd ./build && ant 
     cd ..
   '';
 
+  rpath = stdenv.lib.makeLibraryPath [
+    zlib
+    ncurses
+    readline
+    gccRaw
+  ];
+
+
+
   installPhase = ''
     mkdir -p $out/share/arduino
     cp -r ./build/linux/work/* "$out/share/arduino/"
@@ -34,24 +42,38 @@ stdenv.mkDerivation rec {
       sed -i -e "s|^java|${jdk}/bin/java|" "$out/share/arduino/arduino"
       sed -i -e "s|^LD_LIBRARY_PATH=|LD_LIBRARY_PATH=${gtk2}/lib:|" "$out/share/arduino/arduino"
       ln -sr "$out/share/arduino/arduino" "$out/bin/arduino"
+
+      cp -r build/shared/icons $out/share/arduino
+      mkdir $out/share/applications
+      cp build/linux/dist/arduino.desktop $out/share/applications
+      echo "Icon=$out/share/arduino/icons/128x128/apps/arduino.png" >> \
+        $out/share/applications/arduino.desktop
     ''}
 
     # Fixup "/lib64/ld-linux-x86-64.so.2" like references in ELF executables.
     echo "running patchelf on prebuilt binaries:"
-    find "$out" | while read filepath; do
+    echo "Setting rpath to ${rpath}:"
+    echo "ncurses: ${ncurses}:"
+    find "$out" -type f -executable | while read filepath; do
+        echo "Checking `basename $filepath`"
         if file "$filepath" | grep -q "ELF.*executable"; then
             # skip target firmware files
-            if echo "$filepath" | grep -q "\.elf$"; then
+            if [[ "$filepath" == *.elf ]]; then
                 continue
             fi
-            echo "setting interpreter $(cat "$NIX_CC"/nix-support/dynamic-linker) in $filepath"
+            echo "Patching $filepath"
+            #echo "setting interpreter $(cat "$NIX_CC"/nix-support/dynamic-linker) in $filepath"
             patchelf --set-interpreter "$(cat "$NIX_CC"/nix-support/dynamic-linker)" "$filepath"
             test $? -eq 0 || { echo "patchelf failed to process $filepath"; exit 1; }
+            patchelf --set-rpath ${rpath} "$filepath"
+            test $? -eq 0 || { echo "patchelf failed to set rpath for $filepath"; exit 1; }
         fi
     done
+    # HACK: link libncurses to libtinfo which avrdude requires. Its wrapper
+    # includes the destination directory in the LD_LIBRARY_PATH
+    ln -s ${ncurses}/lib/libncurses.so.5 $out/share/arduino/hardware/tools/avr/lib/libtinfo.so.5
+    ln -s $out/share/arduino/hardware/tools/avr/lib/libtinfo.so.5 $out/share/arduino/hardware/tools/avr/lib/libtinfo.so
 
-    patchelf --set-rpath ${stdenv.lib.makeSearchPath "lib" [ libusb ]} \
-        "$out/share/arduino/hardware/tools/avrdude"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2efc9ea27ad9..aefcc974be81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -520,6 +520,7 @@ let
     jdk = jdk;
     jre = jdk;
     withGui = false;
+    gccRaw = gcc.cc;
   };
 
   apitrace = callPackage ../applications/graphics/apitrace {};
