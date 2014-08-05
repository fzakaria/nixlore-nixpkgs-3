From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add the Pharo language and IDE package
Date: Tue, 05 Aug 2014 13:40:22 +0000
Message-ID: <3471.patch.00b25f0b8e8f@nixpkgs.nixlore.dev>
In-Reply-To: <3471@nixpkgs.nixlore.dev>
References: <3471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3471/commits/00b25f0b8e8fb71aaa4407b7d14701dafcb51c3c
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://pharo.org

I'm one of the developers of Pharo and the creator and maintainer of the
Ubuntu PPA : https://launchpad.net/~pharo/+archive/stable.
---
 pkgs/development/pharo/vm/default.nix         |  79 ++++++++++++++++
 .../vm/patches/fix-cmake-root-directory.patch |  84 ++++++++++++++++++
 .../vm/patches/fix-executable-name.patch      |  14 +++
 .../vm/patches/pharo-is-not-squeak.patch      |  23 +++++
 .../share/applications/pharo-vm.desktop       |  11 +++
 .../share/icons/hicolor/16x16/apps/pharo.png  | Bin 0 -> 902 bytes
 .../icons/hicolor/256x256/apps/pharo.png      | Bin 0 -> 52181 bytes
 .../share/icons/hicolor/32x32/apps/pharo.png  | Bin 0 -> 2368 bytes
 .../share/icons/hicolor/48x48/apps/pharo.png  | Bin 0 -> 4602 bytes
 .../share/mime/packages/pharo-image.xml       |   9 ++
 pkgs/top-level/all-packages.nix               |   2 +
 11 files changed, 222 insertions(+)
 create mode 100644 pkgs/development/pharo/vm/default.nix
 create mode 100644 pkgs/development/pharo/vm/patches/fix-cmake-root-directory.patch
 create mode 100644 pkgs/development/pharo/vm/patches/fix-executable-name.patch
 create mode 100644 pkgs/development/pharo/vm/patches/pharo-is-not-squeak.patch
 create mode 100644 pkgs/development/pharo/vm/resources/share/applications/pharo-vm.desktop
 create mode 100644 pkgs/development/pharo/vm/resources/share/icons/hicolor/16x16/apps/pharo.png
 create mode 100644 pkgs/development/pharo/vm/resources/share/icons/hicolor/256x256/apps/pharo.png
 create mode 100644 pkgs/development/pharo/vm/resources/share/icons/hicolor/32x32/apps/pharo.png
 create mode 100644 pkgs/development/pharo/vm/resources/share/icons/hicolor/48x48/apps/pharo.png
 create mode 100644 pkgs/development/pharo/vm/resources/share/mime/packages/pharo-image.xml

diff --git a/pkgs/development/pharo/vm/default.nix b/pkgs/development/pharo/vm/default.nix
new file mode 100644
index 000000000000..939ff8ec7506
--- /dev/null
+++ b/pkgs/development/pharo/vm/default.nix
@@ -0,0 +1,79 @@
+{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc, mesa, freetype, xlibs, alsaLib }:
+
+stdenv.mkDerivation rec {
+  name = "pharo-vm-core-i386-2014.06.25";
+  system = "x86_32-linux";
+  src = fetchurl {
+    url = http://files.pharo.org/vm/src/vm-unix-sources/pharo-vm-2014.06.25.tar.bz2;
+    md5 = "4d80d8169c2f2f0355c43ee90bbad23f";
+  };
+
+  sources10Zip = fetchurl {
+    url = http://files.pharo.org/sources/PharoV10.sources.zip;
+    md5 = "3476222a0345a6f8f8b6093b5e3b30fb";
+  };
+
+  sources20Zip = fetchurl {
+    url = http://files.pharo.org/sources/PharoV20.sources.zip;
+    md5 = "a145b0733f9d68d9ce6a76270b6b9ec8";
+  };
+
+  sources30Zip = fetchurl {
+    url = http://files.pharo.org/sources/PharoV30.sources.zip;
+    md5 = "bb0a66b8968ef7d0da97ec86331f68c8";
+  };
+
+  # Building
+  preConfigure = ''
+    cd build/
+  '';
+  resources = ./resources;
+  installPhase = ''
+    echo Current directory $(pwd)
+    echo Creating prefix "$prefix"
+    mkdir -p "$prefix/lib/pharo-vm"
+
+    cd ../../results
+
+    mv vm-display-null vm-display-null.so
+    mv vm-display-X11 vm-display-X11.so
+    mv vm-sound-null vm-sound-null.so
+    mv vm-sound-ALSA vm-sound-ALSA.so
+    mv pharo pharo-vm
+
+    cp * "$prefix/lib/pharo-vm"
+
+    cp -R "$resources"/* "$prefix/"
+
+    mkdir $prefix/bin
+
+    chmod u+w $prefix/bin
+    cat > $prefix/bin/pharo-vm-x <<EOF
+    #!${bash}/bin/bash
+
+    # disable parameter expansion to forward all arguments unprocessed to the VM
+    set -f
+
+    exec $prefix/lib/pharo-vm/pharo-vm "\$@"
+    EOF
+
+    cat > $prefix/bin/pharo-vm-nox <<EOF
+    #!${bash}/bin/bash
+
+    # disable parameter expansion to forward all arguments unprocessed to the VM
+    set -f
+
+    exec $prefix/lib/pharo-vm/pharo-vm -vm-display-null "\$@"
+    EOF
+
+    chmod +x $prefix/bin/pharo-vm-x $prefix/bin/pharo-vm-nox
+
+    unzip ${sources10Zip} -d $prefix/lib/pharo-vm/
+    unzip ${sources20Zip} -d $prefix/lib/pharo-vm/
+    unzip ${sources30Zip} -d $prefix/lib/pharo-vm/
+  '';
+
+  patches = [ patches/pharo-is-not-squeak.patch patches/fix-executable-name.patch patches/fix-cmake-root-directory.patch ];
+ 
+  buildInputs = [ bash unzip cmake glibc openssl gcc mesa freetype xlibs.libX11 xlibs.libICE xlibs.libSM alsaLib ];
+}
\ No newline at end of file
diff --git a/pkgs/development/pharo/vm/patches/fix-cmake-root-directory.patch b/pkgs/development/pharo/vm/patches/fix-cmake-root-directory.patch
new file mode 100644
index 000000000000..27cce4d6f4c3
--- /dev/null
+++ b/pkgs/development/pharo/vm/patches/fix-cmake-root-directory.patch
@@ -0,0 +1,84 @@
+From: Damien Cassou <damien.cassou@gmail.com>
+Subject: Fix use of absolute paths in cmake files
+
+* build/directories.cmake
+* build/CMakeLists.txt
+* build/vm-sound-ALSA/CMakeLists.txt
+* build/vm-sound-null/CMakeLists.txt
+* build/vm-display-null/CMakeLists.txt
+* build/vm-display-X11/CMakeLists.txt
+--- a/build/CMakeLists.txt
++++ b/build/CMakeLists.txt
+@@ -71,7 +71,7 @@
+ list(APPEND LINKLIBS m)
+ list(APPEND LINKLIBS dl)
+ list(APPEND LINKLIBS pthread)
+-set(EXECUTABLE_OUTPUT_PATH "/builds/workspace/Pharo-vm-unix-sources/cog/results")
++set(EXECUTABLE_OUTPUT_PATH "${CMAKE_SOURCE_DIR}/../results")
+ add_subdirectory("vm-display-null")
+ add_subdirectory("vm-display-X11")
+ add_subdirectory("vm-sound-ALSA")
+--- a/build/directories.cmake
++++ b/build/directories.cmake
+@@ -1,12 +1,12 @@
+-set(topDir "/builds/workspace/Pharo-vm-unix-sources/cog")
+-set(buildDir "/builds/workspace/Pharo-vm-unix-sources/cog/build")
++set(topDir "${CMAKE_SOURCE_DIR}/..")
++set(buildDir "${CMAKE_SOURCE_DIR}/../build")
+ set(thirdpartyDir "${buildDir}/thirdParty")
+-set(platformsDir "/builds/workspace/Pharo-vm-unix-sources/cog/platforms")
+-set(srcDir "/builds/workspace/Pharo-vm-unix-sources/cog/src")
++set(platformsDir "${CMAKE_SOURCE_DIR}/../platforms")
++set(srcDir "${CMAKE_SOURCE_DIR}/../src")
+ set(srcPluginsDir "${srcDir}/plugins")
+ set(srcVMDir "${srcDir}/vm")
+ set(platformName "unix")
+ set(targetPlatform ${platformsDir}/${platformName})
+ set(crossDir "${platformsDir}/Cross")
+ set(platformVMDir "${targetPlatform}/vm")
+-set(outputDir "/builds/workspace/Pharo-vm-unix-sources/cog/results")
++set(outputDir "${CMAKE_SOURCE_DIR}/../results")
+--- a/build/vm-display-X11/CMakeLists.txt
++++ b/build/vm-display-X11/CMakeLists.txt
+@@ -11,7 +11,7 @@
+ include_directories(${crossDir}/plugins/FilePlugin)
+ include_directories(${targetPlatform}/plugins/B3DAcceleratorPlugin)
+ include_directories(${crossDir}/plugins/B3DAcceleratorPlugin)
+-set(LIBRARY_OUTPUT_PATH "/builds/workspace/Pharo-vm-unix-sources/cog/results")
++set(LIBRARY_OUTPUT_PATH "${CMAKE_SOURCE_DIR}/../results")
+ list(APPEND LINKLIBS SM)
+ list(APPEND LINKLIBS ICE)
+ list(APPEND LINKLIBS GL)
+--- a/build/vm-display-null/CMakeLists.txt
++++ b/build/vm-display-null/CMakeLists.txt
+@@ -11,7 +11,7 @@
+ include_directories(${crossDir}/plugins/FilePlugin)
+ include_directories(${targetPlatform}/plugins/B3DAcceleratorPlugin)
+ include_directories(${crossDir}/plugins/B3DAcceleratorPlugin)
+-set(LIBRARY_OUTPUT_PATH "/builds/workspace/Pharo-vm-unix-sources/cog/results")
++set(LIBRARY_OUTPUT_PATH "${CMAKE_SOURCE_DIR}/../results")
+ target_link_libraries(vm-display-null ${LINKLIBS})
+ set_target_properties(vm-display-null PROPERTIES PREFIX "" SUFFIX "" 
+ 			LINK_FLAGS -m32)
+--- a/build/vm-sound-ALSA/CMakeLists.txt
++++ b/build/vm-sound-ALSA/CMakeLists.txt
+@@ -11,7 +11,7 @@
+ include_directories(${crossDir}/plugins/FilePlugin)
+ include_directories(${targetPlatform}/plugins/B3DAcceleratorPlugin)
+ include_directories(${crossDir}/plugins/B3DAcceleratorPlugin)
+-set(LIBRARY_OUTPUT_PATH "/builds/workspace/Pharo-vm-unix-sources/cog/results")
++set(LIBRARY_OUTPUT_PATH "${CMAKE_SOURCE_DIR}/../results")
+ target_link_libraries(vm-sound-ALSA ${LINKLIBS})
+ set_target_properties(vm-sound-ALSA PROPERTIES PREFIX "" SUFFIX "" 
+ 			LINK_FLAGS -m32)
+--- a/build/vm-sound-null/CMakeLists.txt
++++ b/build/vm-sound-null/CMakeLists.txt
+@@ -11,7 +11,7 @@
+ include_directories(${crossDir}/plugins/FilePlugin)
+ include_directories(${targetPlatform}/plugins/B3DAcceleratorPlugin)
+ include_directories(${crossDir}/plugins/B3DAcceleratorPlugin)
+-set(LIBRARY_OUTPUT_PATH "/builds/workspace/Pharo-vm-unix-sources/cog/results")
++set(LIBRARY_OUTPUT_PATH "${CMAKE_SOURCE_DIR}/../results")
+ target_link_libraries(vm-sound-null ${LINKLIBS})
+ set_target_properties(vm-sound-null PROPERTIES PREFIX "" SUFFIX "" 
+ 			LINK_FLAGS -m32)
diff --git a/pkgs/development/pharo/vm/patches/fix-executable-name.patch b/pkgs/development/pharo/vm/patches/fix-executable-name.patch
new file mode 100644
index 000000000000..b32ed7a32d25
--- /dev/null
+++ b/pkgs/development/pharo/vm/patches/fix-executable-name.patch
@@ -0,0 +1,14 @@
+Change the name of the executable file from Squeak to Pharo
+--- a/platforms/unix/vm-display-X11/sqUnixX11.c
++++ b/platforms/unix/vm-display-X11/sqUnixX11.c
+@@ -153,8 +153,8 @@
+ /*** Variables -- X11 Related ***/
+ 
+ /* name of Squeak windows in Xrm and the WM */
+-#define xResClass	"Squeak"
+-#define xResName	"squeak"
++#define xResClass	"pharo-vm"
++#define xResName	"Pharo"
+ 
+ char		*displayName= 0;	/* name of display, or 0 for $DISPLAY */
+ Display		*stDisplay= null;	/* Squeak display */
diff --git a/pkgs/development/pharo/vm/patches/pharo-is-not-squeak.patch b/pkgs/development/pharo/vm/patches/pharo-is-not-squeak.patch
new file mode 100644
index 000000000000..c06916c96ee3
--- /dev/null
+++ b/pkgs/development/pharo/vm/patches/pharo-is-not-squeak.patch
@@ -0,0 +1,23 @@
+pharo --help must talk about Pharo and not about Squeak
+--- a/platforms/unix/vm-display-X11/sqUnixX11.c
++++ b/platforms/unix/vm-display-X11/sqUnixX11.c
+@@ -7075,8 +7075,8 @@
+   printf("  -lazy                 go to sleep when main window unmapped\n");
+   printf("  -mapdelbs             map Delete key onto Backspace\n");
+   printf("  -nointl               disable international keyboard support\n");
+-  printf("  -notitle              disable the Squeak window title bar\n");
+-  printf("  -title <t>            use t as the Squeak window title instead of the image name\n");
++  printf("  -notitle              disable the Pharo window title bar\n");
++  printf("  -title <t>            use t as the Pharo window title instead of the image name\n");
+   printf("  -ldtoms <n>           launch drop timeout milliseconds\n");
+   printf("  -noxdnd               disable X drag-and-drop protocol support\n");
+   printf("  -optmod <n>           map Mod<n> to the Option key\n");
+@@ -7095,7 +7095,7 @@
+ static void display_printUsageNotes(void)
+ {
+   printf("  Using `unix:0' for <dpy> may improve local display performance.\n");
+-  printf("  -xshm only works when Squeak is running on the X server host.\n");
++  printf("  -xshm only works when Pharo is running on the X server host.\n");
+ }
+ 
+ 
diff --git a/pkgs/development/pharo/vm/resources/share/applications/pharo-vm.desktop b/pkgs/development/pharo/vm/resources/share/applications/pharo-vm.desktop
new file mode 100644
index 000000000000..9061ec9b8e50
--- /dev/null
+++ b/pkgs/development/pharo/vm/resources/share/applications/pharo-vm.desktop
@@ -0,0 +1,11 @@
+[Desktop Entry]
+Name=Pharo VM
+GenericName=Pharo Virtual Machine
+Exec=pharo-vm-x %F
+Icon=pharo
+Terminal=false
+Type=Application
+StartupNotify=false
+Categories=Development;
+MimeType=application/x-pharo-image;
+NoDisplay=true
diff --git a/pkgs/development/pharo/vm/resources/share/icons/hicolor/16x16/apps/pharo.png b/pkgs/development/pharo/vm/resources/share/icons/hicolor/16x16/apps/pharo.png
new file mode 100644
index 0000000000000000000000000000000000000000..7910e17ebc49ab5b0f4404ca5afd661747589b19
GIT binary patch
literal 902
zcmeAS@N?(olHy`uVBq!ia0y~yU=RRd4mJh`2Kmqb6B!s7*pj^6T^Rm@;DWu&Co?cG
za29w(7Bet#3xhBt!>l<H3=9nHC7!;n>~}ah_$_#u|LqoJU|<&Zba4!^IK6bTcgEaM
znIrZ8i_d+p{XQ`~KW~y$Zcw&P)}jeou{Tz+$OqJ{S>%*Gl|$<8ijGHmmwIPAMRROC
zD%Q1Pg|=f&gLL-NHZwJ`Ss8L>ceZ_8c1>k_=DXi@_bv5SZCzl^o@Q)t*uda}z2bjW
zxmhRpwyFJbpPlsUn$>xMjG5c}^sDn%SaVo3%$p}SbIzO+rVHN=G1l4tk!qg*|IYoJ
zmwp6h?|pwgyHL8sHECVjY7to_A-2*r0`hk@TK<iDKW+EY7_D8|ymJ2&Y8EWE-D^LU
zL&`dNTKi=&WhV(&m&6W^maD5yw|brPe7sP7_w6{g0EXNBb9R}}^Lne-of%@bWdC7x
z!S2MKgP(cky*D<tbxSJ@liIq}GNv{&<;|hZ*O@pTou6{#eYBn{Pl>9)<A;*XA8mRJ
zXB=4m`mq0v4fPT|?zhC|gcY$kl)nA_Z`}p|En=&#-JKM2=ZeU2iDomYwW7Bq!usYX
z<kd{uEL{A=f8LQFja#OKbLH2}zPWIb!p*5?PxtQEnf7Fx+I)`QYf@`XyfQ@&{c8U;
zqkDVsp8tZgw&gR+=rZ~)7oX;|xJR>H>Fv{5$*~C+q7vU;O*G}pZoP9<R8FF<oqPHx
zk)rI1Mzw`mYpmACdFtG2D~@FJny9eo-=c<wjzg>0C%+Hp_W2jKXrCe@Q@GOE8!vwv
zb0xb?E%Va0*cjl@d3fjQBaG*aHismhe-QSrdc*9_qgobsf>eJ6zI?UnSLyY$mm9h4
zg_m0Vx@_cqRO*`B4GpDDVy|Uh&wjke^!dj-lJi|IInS9K{8{|_jlKTylh!Q`-Y~6K
zG+Fw;#<Q-Iw=eJev!Pn~r<aFmPk`B@ub!u;?V6xIOFLwBs9TzLJHJiY^X}RAWdA?s
zo_%lrzQ><}ET-<C^L*t!li$ChI)o=`w}%{_@LBbFUusv8PWpZcS;<?G*8g7K+JA1#
z+sE&lUbeP1FLlaYAa(FspUT{o4K=DyX8UwLOEGz~KJDH)p0CgUeOvLG`J8X6_UZg@
zcK7#M=6I|%wq8En+d2OH8lK*H`!}s#TV^)3_UpXxIrC4%zW*t#de$pHfy=3qfq{X+
M)78&qol`;+05Myq!vFvP

literal 0
HcmV?d00001

diff --git a/pkgs/development/pharo/vm/resources/share/icons/hicolor/256x256/apps/pharo.png b/pkgs/development/pharo/vm/resources/share/icons/hicolor/256x256/apps/pharo.png
new file mode 100644
index 0000000000000000000000000000000000000000..f6e881417524fc9d4370786935675eb91d38949c
GIT binary patch
literal 52181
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

literal 0
HcmV?d00001

diff --git a/pkgs/development/pharo/vm/resources/share/icons/hicolor/32x32/apps/pharo.png b/pkgs/development/pharo/vm/resources/share/icons/hicolor/32x32/apps/pharo.png
new file mode 100644
index 0000000000000000000000000000000000000000..ec8a5f95c6c4103616e68eb4186bbe36cea6e5f6
GIT binary patch
literal 2368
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

literal 0
HcmV?d00001

diff --git a/pkgs/development/pharo/vm/resources/share/icons/hicolor/48x48/apps/pharo.png b/pkgs/development/pharo/vm/resources/share/icons/hicolor/48x48/apps/pharo.png
new file mode 100644
index 0000000000000000000000000000000000000000..3f206cf8b18cf18ae1597a0472d3147f24c7d885
GIT binary patch
literal 4602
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
C42%W<

literal 0
HcmV?d00001

diff --git a/pkgs/development/pharo/vm/resources/share/mime/packages/pharo-image.xml b/pkgs/development/pharo/vm/resources/share/mime/packages/pharo-image.xml
new file mode 100644
index 000000000000..927514dd215b
--- /dev/null
+++ b/pkgs/development/pharo/vm/resources/share/mime/packages/pharo-image.xml
@@ -0,0 +1,9 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns='http://www.freedesktop.org/standards/shared-mime-info'>
+  <mime-type type="application/x-pharo-image">
+    <comment>Pharo image file</comment>
+    <comment xml:lang="fr">Fichier d'image Pharo</comment>
+    <glob pattern="*.image"/>
+    <icon name="pharo"/>
+  </mime-type>
+</mime-info>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 463027b2ac50..0489a9539661 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3719,6 +3719,8 @@ let
 
   guile-xcb = callPackage ../development/guile-modules/guile-xcb { };
 
+  pharo-vm = callPackage_i686 ../development/pharo/vm { };
+
   srecord = callPackage ../development/tools/misc/srecord { };
 
   windowssdk = (
