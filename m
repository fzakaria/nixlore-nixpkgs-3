From: "Joshua Cole" <joshuafcole@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update arduino package from 1.0.6 to 1.6.5-r3
Date: Thu, 24 Sep 2015 20:32:16 +0000
Message-ID: <10047.patch.ddb765c1b8a8@nixpkgs.nixlore.dev>
In-Reply-To: <10047@nixpkgs.nixlore.dev>
References: <10047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10047/commits/ddb765c1b8a8b221092e07e66d9969730f48fa6a
X-GitHub-Login: joshuafcole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arduino/arduino-core/default.nix          | 34 ++++++++++++++-----
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
index 7a960dc931b9..991a5cd1251d 100644
--- a/pkgs/development/arduino/arduino-core/default.nix
+++ b/pkgs/development/arduino/arduino-core/default.nix
@@ -1,25 +1,26 @@
-{ stdenv, fetchFromGitHub, jdk, jre, ant, coreutils, gnugrep, file, libusb
-, withGui ? false, gtk2 ? null
+{ stdenv, fetchFromGitHub, jdk, jre, ant, coreutils, gnugrep, file, unzip
+, libusb, readline, ncurses, zlib
+, withGui ? true, gtk2 ? null
 }:
 
 assert withGui -> gtk2 != null;
 
 stdenv.mkDerivation rec {
 
-  version = "1.0.6";
+  version = "1.6.5-r3";
   name = "arduino${stdenv.lib.optionalString (withGui == false) "-core"}-${version}";
 
   src = fetchFromGitHub {
     owner = "arduino";
     repo = "Arduino";
     rev = "${version}";
-    sha256 = "0nr5b719qi03rcmx6swbhccv6kihxz3b8b6y46bc2j348rja5332";
+    sha256 = "1shfc09hpq9nzmb114v0bvx26zwl7d5mf5ijyhc45gzhda4670r6";
   };
 
-  buildInputs = [ jdk ant file ];
+  buildInputs = [ jdk ant file unzip ];
 
   buildPhase = ''
-    cd ./core && ant 
+    cd ./arduino-core && ant
     cd ../build && ant 
     cd ..
   '';
@@ -31,11 +32,13 @@ stdenv.mkDerivation rec {
 
     ${stdenv.lib.optionalString withGui ''
       mkdir -p "$out/bin"
-      sed -i -e "s|^java|${jdk}/bin/java|" "$out/share/arduino/arduino"
+      sed -i -e "s|^JAVA=java|JAVA=${jdk}/bin/java|" "$out/share/arduino/arduino"
       sed -i -e "s|^LD_LIBRARY_PATH=|LD_LIBRARY_PATH=${gtk2}/lib:|" "$out/share/arduino/arduino"
       ln -sr "$out/share/arduino/arduino" "$out/bin/arduino"
     ''}
 
+    ln -s "${ncurses}/lib/libncursesw.so.5" "$out/share/arduino/hardware/tools/avr/lib/libtinfo.so.5"
+
     # Fixup "/lib64/ld-linux-x86-64.so.2" like references in ELF executables.
     echo "running patchelf on prebuilt binaries:"
     find "$out" | while read filepath; do
@@ -50,8 +53,21 @@ stdenv.mkDerivation rec {
         fi
     done
 
-    patchelf --set-rpath ${stdenv.lib.makeSearchPath "lib" [ libusb ]} \
-        "$out/share/arduino/hardware/tools/avrdude"
+    patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ]} \
+             "$out/share/arduino/lib/libastylej.so"
+
+    find "$out/share/arduino/hardware/tools/avr/bin/" -type f | while read filepath; do
+      if file "$filepath" | grep -q "ELF.*executable"; then
+        echo "Setting rpath for $filepath"
+        patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ zlib libusb readline ncurses "$out/share/arduino/hardware/tools/avr/" ]} "$filepath"
+      fi
+    done
+    find "$out/share/arduino/hardware/tools/avr/avr/bin/" -type f | while read filepath; do
+      if file "$filepath" | grep -q "ELF.*executable"; then
+        echo "Setting rpath for $filepath"
+        patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ zlib ]} "$filepath"
+      fi
+    done
   '';
 
   meta = with stdenv.lib; {
