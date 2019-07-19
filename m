From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] Do not use $pkg/usr, it confuses nix
Date: Fri, 19 Jul 2019 10:12:21 +0000
Message-ID: <65069.patch.bb8313da1d5f@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/bb8313da1d5f38fe69649b1850660635d01d1b9f
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix expects to find things in /include, /lib, etc.
Now, libs and includes are also auto-detected for cndrvcups-common
---
 capt.nix   | 77 +++++++++++++++++++++++++-----------------------------
 common.nix | 18 ++++++-------
 2 files changed, 44 insertions(+), 51 deletions(-)

diff --git a/capt.nix b/capt.nix
index 2ccf5fd94feb..1aafc1a6f452 100644
--- a/capt.nix
+++ b/capt.nix
@@ -36,32 +36,25 @@ stdenv.mkDerivation rec {
     do
         pushd $_dir
           autoreconf -fi
-          LDFLAGS=-L${cndrvcups-common}/usr/lib \
-            CPPFLAGS=-I${cndrvcups-common}/usr/include \
-            ./autogen.sh --prefix=$out/usr \
-            --enable-progpath=$out/usr/bin --disable-static
+          ./autogen.sh --prefix=$out --enable-progpath=$out/bin --disable-static
         popd
     done
 
     pushd statusui
       autoreconf -fi
-      LDFLAGS=-L${cndrvcups-common}/usr/lib \
+      CPPFLAGS=-I${libxml2.dev}/include/libxml2 \
         LIBS='-lpthread -lgdk-x11-2.0 -lgobject-2.0 -lglib-2.0 -latk-1.0 -lgdk_pixbuf-2.0' \
-        CPPFLAGS="-I${cndrvcups-common}/usr/include -I${libxml2.dev}/include/libxml2" \
-        ./autogen.sh --prefix=$out/usr --disable-static
+        ./autogen.sh --prefix=$out --disable-static
     popd
 
     pushd cngplp
-      LDFLAGS=-L${cndrvcups-common}/usr/lib autoreconf -fi
-      LDFLAGS=-L${cndrvcups-common}/usr/lib \
-        CPPFLAGS=-I${cndrvcups-common}/usr/include \
-        ./autogen.sh --prefix=$out/usr --libdir=$out/usr/lib
+      autoreconf -fi
+      ./autogen.sh --prefix=$out --libdir=$out/lib
     popd
 
     pushd cngplp/files
-      LDFLAGS=-L${cndrvcups-common}/usr/lib autoreconf -fi
-      LDFLAGS=-L${cndrvcups-common}/usr/lib \
-        CPPFLAGS=-I${cndrvcups-common}/usr/include ./autogen.sh
+      autoreconf -fi
+      ./autogen.sh
     popd
   '';
 
@@ -95,43 +88,43 @@ stdenv.mkDerivation rec {
     #   ln -s libcnaccm.so.1.0 libcnaccm.so
     # popd
     #
-    # install -dm755 $out/usr/bin
+    # install -dm755 $out/bin
     #
-    # install -c libs/captdrv            $out/usr/bin
-    # install -c libs/captfilter         $out/usr/bin
-    # install -c libs/captmon/captmon    $out/usr/bin
-    # install -c libs/captmon2/captmon2  $out/usr/bin
-    # install -c libs/captemon/captmon*  $out/usr/bin
+    # install -c libs/captdrv            $out/bin
+    # install -c libs/captfilter         $out/bin
+    # install -c libs/captmon/captmon    $out/bin
+    # install -c libs/captmon2/captmon2  $out/bin
+    # install -c libs/captemon/captmon*  $out/bin
     #
     # ##FIXME: currently install x64 only, find the way to choose
-    # install -c libs64/ccpd       $out/usr/bin
-    # install -c libs64/ccpdadmin  $out/usr/bin
-    # # install -c libs/ccpd       $out/usr/bin
-    # # install -c libs/ccpdadmin  $out/usr/bin
+    # install -c libs64/ccpd       $out/bin
+    # install -c libs64/ccpdadmin  $out/bin
+    # # install -c libs/ccpd       $out/bin
+    # # install -c libs/ccpdadmin  $out/bin
     #
     # install -dm755 $out/etc
     # install -c samples/ccpd.conf  $out/etc
     #
-    # install -dm755 $out/usr/share/ccpd
-    # install -c libs/ccpddata/CNA*L.BIN    $out/usr/share/ccpd
-    # install -c libs/ccpddata/CNA*LS.BIN   $out/usr/share/ccpd
-    # install -c libs/ccpddata/cnab6cl.bin  $out/usr/share/ccpd
-    # install -c libs/captemon/CNAC*.BIN    $out/usr/share/ccpd
+    # install -dm755 $out/share/ccpd
+    # install -c libs/ccpddata/CNA*L.BIN    $out/share/ccpd
+    # install -c libs/ccpddata/CNA*LS.BIN   $out/share/ccpd
+    # install -c libs/ccpddata/cnab6cl.bin  $out/share/ccpd
+    # install -c libs/captemon/CNAC*.BIN    $out/share/ccpd
     #
-    # install -dm755 $out/usr/share/captfilter
-    # install -c libs/CnA*INK.DAT $out/usr/share/captfilter
+    # install -dm755 $out/share/captfilter
+    # install -c libs/CnA*INK.DAT $out/share/captfilter
     #
-    # install -dm755 $out/usr/share/captmon
-    # install -c libs/captmon/msgtable.xml    $out/usr/share/captmon
-    # install -dm755 $out/usr/share/captmon2
-    # install -c libs/captmon2/msgtable2.xml  $out/usr/share/captmon2
-    # install -dm755 $out/usr/share/captemon
-    # install -c libs/captemon/msgtablelbp*   $out/usr/share/captemon
-    # install -c libs/captemon/msgtablecn*    $out/usr/share/captemon
-    # install -dm755 $out/usr/share/caepcm
-    # install -c -m 644 data/C*   $out/usr/share/caepcm
-    # install -dm755 $out/usr/share/doc/capt-src
-    # install -c -m 644 *capt*.txt $out/usr/share/doc/capt-src
+    # install -dm755 $out/share/captmon
+    # install -c libs/captmon/msgtable.xml    $out/share/captmon
+    # install -dm755 $out/share/captmon2
+    # install -c libs/captmon2/msgtable2.xml  $out/share/captmon2
+    # install -dm755 $out/share/captemon
+    # install -c libs/captemon/msgtablelbp*   $out/share/captemon
+    # install -c libs/captemon/msgtablecn*    $out/share/captemon
+    # install -dm755 $out/share/caepcm
+    # install -c -m 644 data/C*   $out/share/caepcm
+    # install -dm755 $out/share/doc/capt-src
+    # install -c -m 644 *capt*.txt $out/share/doc/capt-src
   '';
 
   meta = with stdenv.lib; {
diff --git a/common.nix b/common.nix
index 11c9c647f4c5..c83302e63ad1 100644
--- a/common.nix
+++ b/common.nix
@@ -30,18 +30,18 @@ stdenv.mkDerivation rec {
   configurePhase = ''
     pushd buftool
       autoreconf -fi
-      ./autogen.sh --prefix=$out/usr --libdir=$out/usr/lib
+      ./autogen.sh --prefix=$out --libdir=$out/lib
     popd
 
     pushd cngplp
       autoreconf -fi
       LIBS='-lgmodule-2.0 -lgtk-x11-2.0 -lglib-2.0 -lgobject-2.0'\
-        ./autogen.sh --prefix=$out/usr --libdir=$out/usr/lib
+        ./autogen.sh --prefix=$out --libdir=$out/lib
     popd
 
     pushd backend
       autoreconf -fi
-      ./autogen.sh --prefix=$out/usr --libdir=$out/usr/lib
+      ./autogen.sh --prefix=$out --libdir=$out/lib
     popd
   '';
 
@@ -63,15 +63,15 @@ stdenv.mkDerivation rec {
     done
 
     pushd c3plmod_ipc
-      DESTDIR=$out LIBDIR=$out/usr/lib make install
+      DESTDIR=$out LIBDIR=$out/lib make install
     popd
 
     ##HACK: `make install` install files to wrong directory
-    cp -rv $out/$out/usr/* $out/usr
+    cp -rv $out/$out/* $out
     rm -r $out/nix
 
-    install -dm755 $out/usr/bin
-    install -c -m 755 libs/c3pldrv $out/usr/bin
+    install -dm755 $out/bin
+    install -c -m 755 libs/c3pldrv $out/bin
     install -dm755 $out/lib
     install -c -m 755 libs/libcaiowrap.so.1.0.0   $out/lib
     install -c -m 755 libs/libcaiousb.so.1.0.0    $out/lib
@@ -100,8 +100,8 @@ stdenv.mkDerivation rec {
       ln -s libColorGearC.so.0.0.0 libColorGearC.so
     popd
 
-    install -dm755 $out/usr/share/caepcm
-    install -c -m 644 data/*.ICC  $out/usr/share/caepcm
+    install -dm755 $out/share/caepcm
+    install -c -m 644 data/*.ICC  $out/share/caepcm
   '';
 
   meta = with stdenv.lib; {
