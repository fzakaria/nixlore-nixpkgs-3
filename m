From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] fix directory name cannon -> canon
Date: Fri, 19 Jul 2019 10:12:31 +0000
Message-ID: <65069.patch.d2204ebbb64b@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/d2204ebbb64b5693a6da4ed9cdff4c05e159ad14
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-patch-missing-include.patch          |  24 ---
 .../0002-add-ccpd-service.patch               |  32 ----
 pkgs/misc/drivers/cannon-cups-capt/README.md  |   3 -
 pkgs/misc/drivers/cannon-cups-capt/TODO.md    |   7 -
 pkgs/misc/drivers/cannon-cups-capt/capt.nix   | 156 ------------------
 pkgs/misc/drivers/cannon-cups-capt/common.nix | 127 --------------
 .../misc/drivers/cannon-cups-capt/default.nix |  78 ---------
 pkgs/misc/drivers/cannon-cups-capt/doc.nix    |  35 ----
 .../0001-patch-missing-include.patch          |  24 +++
 .../0002-add-ccpd-service.patch               |  32 ++++
 pkgs/misc/drivers/canon-cups-capt/README.md   |   3 +
 pkgs/misc/drivers/canon-cups-capt/TODO.md     |   7 +
 pkgs/misc/drivers/canon-cups-capt/capt.nix    | 156 ++++++++++++++++++
 pkgs/misc/drivers/canon-cups-capt/common.nix  | 127 ++++++++++++++
 pkgs/misc/drivers/canon-cups-capt/default.nix |  78 +++++++++
 pkgs/misc/drivers/canon-cups-capt/doc.nix     |  35 ++++
 16 files changed, 462 insertions(+), 462 deletions(-)
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/0001-patch-missing-include.patch
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/0002-add-ccpd-service.patch
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/README.md
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/TODO.md
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/capt.nix
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/common.nix
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/default.nix
 delete mode 100644 pkgs/misc/drivers/cannon-cups-capt/doc.nix
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/0001-patch-missing-include.patch
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/0002-add-ccpd-service.patch
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/README.md
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/TODO.md
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/capt.nix
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/common.nix
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/default.nix
 create mode 100644 pkgs/misc/drivers/canon-cups-capt/doc.nix

diff --git a/pkgs/misc/drivers/cannon-cups-capt/0001-patch-missing-include.patch b/pkgs/misc/drivers/cannon-cups-capt/0001-patch-missing-include.patch
deleted file mode 100644
index 41c94f4f8b86..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/0001-patch-missing-include.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 8d7a40c2a09a541916bb10f27eb9557414055780 Mon Sep 17 00:00:00 2001
-From: Guillaume Maudoux <guillaume.maudoux@uclouvain.be>
-Date: Sun, 7 Jul 2019 19:57:50 +0200
-Subject: [PATCH] patch missing include
-
----
- statusui/src/ppapdata.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/statusui/src/ppapdata.c b/statusui/src/ppapdata.c
-index 980e4e1..4e1c658 100644
---- a/statusui/src/ppapdata.c
-+++ b/statusui/src/ppapdata.c
-@@ -23,6 +23,7 @@
- #include <string.h>
- 
- #include <cups/cups.h>
-+#include <cups/ppd.h>
- #include "uimain.h"
- #include "cnsktmodule.h"
- 
--- 
-2.22.0
-
diff --git a/pkgs/misc/drivers/cannon-cups-capt/0002-add-ccpd-service.patch b/pkgs/misc/drivers/cannon-cups-capt/0002-add-ccpd-service.patch
deleted file mode 100644
index e05939a4190f..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/0002-add-ccpd-service.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From c17bef56af57eaa95113d792abdaf22ffc9688d0 Mon Sep 17 00:00:00 2001
-From: wisut hantanong <wizzup@gmail.com>
-Date: Wed, 10 Jul 2019 16:14:42 +0700
-Subject: [PATCH] add ccpd.service
-
----
- ccpd.service | 13 +++++++++++++
- 1 file changed, 13 insertions(+)
- create mode 100644 Misc/ccpd.service
-
-diff --git a/ccpd.service b/ccpd.service
-new file mode 100644
-index 0000000..387bc9f
---- /dev/null
-+++ b/ccpd.service
-@@ -0,0 +1,13 @@
-+# original : https://aur.archlinux.org/cgit/aur.git/plain/ccpd.service?h=capt-src
-+
-+[Unit]
-+Description=Canon CAPT daemon
-+Requires=org.cups.cupsd.service
-+After=org.cups.cupsd.service
-+
-+[Service]
-+Type=forking
-+ExecStart=/usr/bin/ccpd
-+
-+[Install]
-+WantedBy=printer.target
--- 
-2.22.0
-
diff --git a/pkgs/misc/drivers/cannon-cups-capt/README.md b/pkgs/misc/drivers/cannon-cups-capt/README.md
deleted file mode 100644
index 7c64e9c6c3c8..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/README.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# Work in progress
-
-Trying to build Canon CAPT drivers for NixOS
diff --git a/pkgs/misc/drivers/cannon-cups-capt/TODO.md b/pkgs/misc/drivers/cannon-cups-capt/TODO.md
deleted file mode 100644
index 8c2a4a9d7ae1..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/TODO.md
+++ /dev/null
@@ -1,7 +0,0 @@
-# TODO
-
-- update META
-- fix the #FIXME, #HACK
-- install ppd fils and cups-filters to cups??
-
-
diff --git a/pkgs/misc/drivers/cannon-cups-capt/capt.nix b/pkgs/misc/drivers/cannon-cups-capt/capt.nix
deleted file mode 100644
index ebaa519b104c..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/capt.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{
-  stdenv, fetchzip,
-  autoconf,
-  automake,
-  libtool,
-  glib,
-  gnome2,
-  pkgconfig,
-  libxml2,
-  cndrvcups-common
-}:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  pname = "cndrvcups-capt";
-  version = "2.71";
-
-  src = fetchzip {
-    url = "http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz";
-    sha256 = "0agpai89vvqmjkkkk2gpmxmphmdjhiq159b96r9gybvd1c1l0dds";
-  };
-
-  patches = [ ./0001-patch-missing-include.patch ];
-
-  unpackPhase = ''
-    mkdir -p ${name}
-
-    tar -xzf $src/Src/${name}-1.tar.gz \
-      -C ${name} --strip-components=1
-
-    sourceRoot=${name}
-  '';
-
-  buildInputs = [
-    autoconf
-    automake
-    glib
-    gnome2.gtk
-    gnome2.libglade
-    libtool
-    pkgconfig
-
-    cndrvcups-common
-  ];
-
-  # install directions based on arch PKGBUILD file
-  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
-
-  configurePhase = ''
-    for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3
-    do
-        pushd $_dir
-          autoreconf -fi
-          ./autogen.sh --prefix=$out --enable-progpath=$out/bin --disable-static
-        popd
-    done
-
-    pushd statusui
-      autoreconf -fi
-      CPPFLAGS=$(pkg-config --cflags libxml-2.0) \
-        LIBS='-lpthread -lgdk-x11-2.0 -lgobject-2.0 -lglib-2.0 -latk-1.0 -lgdk_pixbuf-2.0' \
-        ./autogen.sh --prefix=$out --disable-static
-    popd
-
-    pushd cngplp
-      autoreconf -fi
-      ./autogen.sh --prefix=$out --libdir=$out/lib
-    popd
-
-    pushd cngplp/files
-      autoreconf -fi
-      ./autogen.sh
-    popd
-  '';
-
-  buildPhase = ''
-    make
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-
-    for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3 statusui cngplp
-    do
-        pushd $_dir
-          make install DESTDIR=$out
-        popd
-    done
-
-    ##HACK: `make install` install files to wrong directory
-    cp -rv $out/$out/* $out
-    rm -r $out/nix
-
-    ##HACK: move files from $out/usr to $out
-    cp -rv $out/usr/* $out
-    rm -r $out/usr
-
-    install -dm755 $out/lib
-    install -c libs/libcaptfilter.so.1.0.0  $out/lib
-    install -c libs/libcaiocaptnet.so.1.0.0 $out/lib
-    install -c libs/libcncaptnpm.so.2.0.1   $out/lib
-    install -c -m 755 libs/libcnaccm.so.1.0 $out/lib
-
-    pushd $out/lib
-      ln -s libcaptfilter.so.1.0.0 libcaptfilter.so.1
-      ln -s libcaptfilter.so.1.0.0 libcaptfilter.so
-      ln -s libcaiocaptnet.so.1.0.0 libcaiocaptnet.so.1
-      ln -s libcaiocaptnet.so.1.0.0 libcaiocaptnet.so
-      ln -s libcncaptnpm.so.2.0.1 libcncaptnpm.so.2
-      ln -s libcncaptnpm.so.2.0.1 libcncaptnpm.so
-      ln -s libcnaccm.so.1.0 libcnaccm.so.1
-      ln -s libcnaccm.so.1.0 libcnaccm.so
-    popd
-
-    install -dm755 $out/bin
-    install -c libs/captdrv            $out/bin
-    install -c libs/captfilter         $out/bin
-    install -c libs/captmon/captmon    $out/bin
-    install -c libs/captmon2/captmon2  $out/bin
-    install -c libs/captemon/captmon*  $out/bin
-
-    ##FIXME: currently install x64 only, find the way to choose
-    install -c libs64/ccpd       $out/bin
-    install -c libs64/ccpdadmin  $out/bin
-    # install -c libs/ccpd       $out/bin
-    # install -c libs/ccpdadmin  $out/bin
-
-    install -dm755 $out/etc
-    install -c samples/ccpd.conf  $out/etc
-
-    install -dm755 $out/share/ccpd
-    install -c libs/ccpddata/CNA*L.BIN    $out/share/ccpd
-    install -c libs/ccpddata/CNA*LS.BIN   $out/share/ccpd
-    install -c libs/ccpddata/cnab6cl.bin  $out/share/ccpd
-    install -c libs/captemon/CNAC*.BIN    $out/share/ccpd
-
-    install -dm755 $out/share/captfilter
-    install -c libs/CnA*INK.DAT $out/share/captfilter
-
-    install -dm755 $out/share/captmon
-    install -c libs/captmon/msgtable.xml    $out/share/captmon
-    install -dm755 $out/share/captmon2
-    install -c libs/captmon2/msgtable2.xml  $out/share/captmon2
-    install -dm755 $out/share/captemon
-    install -c libs/captemon/msgtablelbp*   $out/share/captemon
-    install -c libs/captemon/msgtablecn*    $out/share/captemon
-    install -dm755 $out/share/caepcm
-    install -c -m 644 data/C*   $out/share/caepcm
-    install -dm755 $out/share/doc/capt-src
-    install -c -m 644 *capt*.txt $out/share/doc/capt-src
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Canon CAPT driver - capt module";
-  };
-}
diff --git a/pkgs/misc/drivers/cannon-cups-capt/common.nix b/pkgs/misc/drivers/cannon-cups-capt/common.nix
deleted file mode 100644
index 62e8aeba07f0..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/common.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  stdenv, fetchzip,
-  autoconf,
-  automake,
-  glib,
-  gnome2,
-  libtool,
-  pkgconfig
-}:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  pname = "cndrvcups-common";
-  version = "3.21";
-
-  src = fetchzip {
-    url = "http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz";
-    sha256 = "0agpai89vvqmjkkkk2gpmxmphmdjhiq159b96r9gybvd1c1l0dds";
-  };
-
-  unpackPhase = ''
-    mkdir -p ${name}
-
-    tar -xzf $src/Src/${name}-1.tar.gz \
-      -C ${name} --strip-components=1
-
-    sourceRoot=${name}
-  '';
-
-  buildInputs = [
-    autoconf
-    automake
-    glib
-    gnome2.gtk
-    gnome2.libglade
-    libtool
-    pkgconfig
-  ];
-
-  # install directions based on arch PKGBUILD file
-  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
-
-  configurePhase = ''
-    pushd buftool
-      autoreconf -fi
-      ./autogen.sh --prefix=$out --libdir=$out/lib
-    popd
-
-    pushd cngplp
-      autoreconf -fi
-      LIBS='-lgmodule-2.0 -lgtk-x11-2.0 -lglib-2.0 -lgobject-2.0'\
-        ./autogen.sh --prefix=$out --libdir=$out/lib
-    popd
-
-    pushd backend
-      autoreconf -fi
-      ./autogen.sh --prefix=$out --libdir=$out/lib
-    popd
-  '';
-
-  buildPhase = ''
-    make
-
-    pushd c3plmod_ipc
-      make
-    popd
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-    for _dir in buftool cngplp backend
-    do
-        pushd $_dir
-          make install DESTDIR=$out
-        popd
-    done
-
-    pushd c3plmod_ipc
-      make install DESTDIR=$out LIBDIR=$out/lib
-    popd
-
-    ##HACK: `make install` install files to wrong directory
-    cp -rv $out/$out/* $out
-    rm -r $out/nix
-
-    ##HACK: move files from $out/usr to $out
-    cp -rv $out/usr/* $out
-    rm -r $out/usr
-
-    install -dm755 $out/bin
-    install -c -m 755 libs/c3pldrv $out/bin
-    install -dm755 $out/lib
-    install -c -m 755 libs/libcaiowrap.so.1.0.0   $out/lib
-    install -c -m 755 libs/libcaiousb.so.1.0.0    $out/lib
-    install -c -m 755 libs/libc3pl.so.0.0.1       $out/lib
-    install -c -m 755 libs/libcaepcm.so.1.0       $out/lib
-    install -c -m 755 libs/libColorGear.so.0.0.0  $out/lib
-    install -c -m 755 libs/libColorGearC.so.0.0.0 $out/lib
-    install -c -m 755 libs/libcanon_slim.so.1.0.0 $out/lib
-
-    pushd $out/lib
-      ln -s libc3pl.so.0.0.1 libc3pl.so.0
-      ln -s libc3pl.so.0.0.1 libc3pl.so
-      ln -s libcaepcm.so.1.0 libcaepcm.so.1
-      ln -s libcaepcm.so.1.0 libcaepcm.so
-      ln -s libcaiowrap.so.1.0.0 libcaiowrap.so.1
-      ln -s libcaiowrap.so.1.0.0 libcaiowrap.so
-      ln -s libcaiousb.so.1.0.0 libcaiousb.so.1
-      ln -s libcaiousb.so.1.0.0 libcaiousb.so
-      ln -s libcanonc3pl.so.1.0.0 libcanonc3pl.so.1
-      ln -s libcanonc3pl.so.1.0.0 libcanonc3pl.so
-      ln -s libcanon_slim.so.1.0.0 libcanon_slim.so.1
-      ln -s libcanon_slim.so.1.0.0 libcanon_slim.so
-      ln -s libColorGear.so.0.0.0 libColorGear.so.0
-      ln -s libColorGear.so.0.0.0 libColorGear.so
-      ln -s libColorGearC.so.0.0.0 libColorGearC.so.0
-      ln -s libColorGearC.so.0.0.0 libColorGearC.so
-    popd
-
-    install -dm755 $out/share/caepcm
-    install -c -m 644 data/*.ICC  $out/share/caepcm
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Canon CAPT driver - common module";
-  };
-}
diff --git a/pkgs/misc/drivers/cannon-cups-capt/default.nix b/pkgs/misc/drivers/cannon-cups-capt/default.nix
deleted file mode 100644
index 3732f73c668e..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv, callPackage,
-  tree
-}:
-
-let
-  common = callPackage ./common.nix {};
-  capt = callPackage ./capt.nix { cndrvcups-common = common;};
-  doc = callPackage ./doc.nix {};
-in
-  stdenv.mkDerivation rec {
-    name = "${pname}-${version}";
-    pname = "capt-driverpack";
-    version = "2.71";
-
-    src = null;
-
-    patches = [ ./0002-add-ccpd-service.patch ];
-
-    buildInputs = [
-      common capt doc
-      tree
-    ];
-
-    # install directions based on arch PKGBUILD file
-    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
-
-    phases = [ "patchPhase" "installPhase" ];
-
-    installPhase = ''
-      set -ex
-
-      mkdir -p $out
-
-      ##NOTE: list output of `common` and `capt` for debugging
-      tree ${common} > $out/common_build.log
-      tree ${capt} > $out/capt_build.log
-      tree ${doc} > $out/doc_build.log
-
-      ##TODO: check how Nix's systemd works
-      ## Installation of the custom Arch Linux CCPD systemd service
-      substituteInPlace ccpd.service \
-        --replace ExecStart=/usr/bin/ccpd ExecStart=${capt}/bin/ccpd
-
-      install -dm755 $out/lib/systemd/system/
-      install -Dm664 ccpd.service $out/lib/systemd/system/ccpd.service
-
-      ###################################################################
-      ##FIXME: the problematic code collected here to be able to cache `capt.nix` build
-      ##       move the corresponding line back to where is should belong
-
-      ##FIXME: stuck with invalid group `lp`
-      # install -dm750 -o root -g lp $out/var/captmon/
-
-      ##FIXME: how to install a ppd to cups?, need to?
-      ##       capt's ppd files are in ${capt}/share/cups/model
-      # install -dm755 $out/share/ppd/cupsfilters/
-      # for _f in ${capt}/share/cups/model/CN*CAPT*.ppd; do
-      #   ln -s $_f $out/share/ppd/cupsfilters
-      # done
-    '';
-
-    meta = with stdenv.lib; {
-      description = "Canon CAPT driver pack";
-      homepage = https://global.canon;
-      maintainers = [ maintainers.wizzup ];
-      platforms = platforms.linux;
-
-      #NOTE: desc taken from : https://th.canon/th/support/0100459601/7
-      longDescription = ''
-        This CAPT printer driver provides printing functions for Canon LBP printers operating under the CUPS (Common Unix Printing System) environment, a printing system that functions on Linux operating systems.
-      '';
-
-      #FIXME: not sure about license
-      #       https://th.canon/en/support/0100459601/7
-      # license = licenses.gpl3Plus;
-    };
-
-  }
diff --git a/pkgs/misc/drivers/cannon-cups-capt/doc.nix b/pkgs/misc/drivers/cannon-cups-capt/doc.nix
deleted file mode 100644
index ce4c42a946b4..000000000000
--- a/pkgs/misc/drivers/cannon-cups-capt/doc.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  stdenv, fetchzip
-}:
-
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  pname = "cndrvcups-doc";
-  version = "2.71";
-
-  src = fetchzip {
-    url = "http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz";
-    sha256 = "0agpai89vvqmjkkkk2gpmxmphmdjhiq159b96r9gybvd1c1l0dds";
-  };
-
-  postUnpack = "sourceRoot=\${sourceRoot}/Doc";
-
-  # install directions based on arch PKGBUILD file
-  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
-
-  installPhase = ''
-    mkdir -p $out
-
-    # Custom License
-    install -dm755 $out/share/licenses
-    install -Dm664 LICENSE-EN.txt $out/share/licenses/LICENSE-EN.txt
-
-    # Guide & README
-    install -Dm664 guide-capt-2.7xUK.tar.gz $out/share/doc/capt-src/guide-capt-2.7xUK.tar.gz
-    install -Dm664 README-capt-2.71UK.txt $out/share/doc/capt-src/README-capt-2.71UK.txt
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Canon CAPT driver - documentation module";
-  };
-}
diff --git a/pkgs/misc/drivers/canon-cups-capt/0001-patch-missing-include.patch b/pkgs/misc/drivers/canon-cups-capt/0001-patch-missing-include.patch
new file mode 100644
index 000000000000..41c94f4f8b86
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/0001-patch-missing-include.patch
@@ -0,0 +1,24 @@
+From 8d7a40c2a09a541916bb10f27eb9557414055780 Mon Sep 17 00:00:00 2001
+From: Guillaume Maudoux <guillaume.maudoux@uclouvain.be>
+Date: Sun, 7 Jul 2019 19:57:50 +0200
+Subject: [PATCH] patch missing include
+
+---
+ statusui/src/ppapdata.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/statusui/src/ppapdata.c b/statusui/src/ppapdata.c
+index 980e4e1..4e1c658 100644
+--- a/statusui/src/ppapdata.c
++++ b/statusui/src/ppapdata.c
+@@ -23,6 +23,7 @@
+ #include <string.h>
+ 
+ #include <cups/cups.h>
++#include <cups/ppd.h>
+ #include "uimain.h"
+ #include "cnsktmodule.h"
+ 
+-- 
+2.22.0
+
diff --git a/pkgs/misc/drivers/canon-cups-capt/0002-add-ccpd-service.patch b/pkgs/misc/drivers/canon-cups-capt/0002-add-ccpd-service.patch
new file mode 100644
index 000000000000..e05939a4190f
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/0002-add-ccpd-service.patch
@@ -0,0 +1,32 @@
+From c17bef56af57eaa95113d792abdaf22ffc9688d0 Mon Sep 17 00:00:00 2001
+From: wisut hantanong <wizzup@gmail.com>
+Date: Wed, 10 Jul 2019 16:14:42 +0700
+Subject: [PATCH] add ccpd.service
+
+---
+ ccpd.service | 13 +++++++++++++
+ 1 file changed, 13 insertions(+)
+ create mode 100644 Misc/ccpd.service
+
+diff --git a/ccpd.service b/ccpd.service
+new file mode 100644
+index 0000000..387bc9f
+--- /dev/null
++++ b/ccpd.service
+@@ -0,0 +1,13 @@
++# original : https://aur.archlinux.org/cgit/aur.git/plain/ccpd.service?h=capt-src
++
++[Unit]
++Description=Canon CAPT daemon
++Requires=org.cups.cupsd.service
++After=org.cups.cupsd.service
++
++[Service]
++Type=forking
++ExecStart=/usr/bin/ccpd
++
++[Install]
++WantedBy=printer.target
+-- 
+2.22.0
+
diff --git a/pkgs/misc/drivers/canon-cups-capt/README.md b/pkgs/misc/drivers/canon-cups-capt/README.md
new file mode 100644
index 000000000000..7c64e9c6c3c8
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/README.md
@@ -0,0 +1,3 @@
+# Work in progress
+
+Trying to build Canon CAPT drivers for NixOS
diff --git a/pkgs/misc/drivers/canon-cups-capt/TODO.md b/pkgs/misc/drivers/canon-cups-capt/TODO.md
new file mode 100644
index 000000000000..8c2a4a9d7ae1
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/TODO.md
@@ -0,0 +1,7 @@
+# TODO
+
+- update META
+- fix the #FIXME, #HACK
+- install ppd fils and cups-filters to cups??
+
+
diff --git a/pkgs/misc/drivers/canon-cups-capt/capt.nix b/pkgs/misc/drivers/canon-cups-capt/capt.nix
new file mode 100644
index 000000000000..ebaa519b104c
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/capt.nix
@@ -0,0 +1,156 @@
+{
+  stdenv, fetchzip,
+  autoconf,
+  automake,
+  libtool,
+  glib,
+  gnome2,
+  pkgconfig,
+  libxml2,
+  cndrvcups-common
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "cndrvcups-capt";
+  version = "2.71";
+
+  src = fetchzip {
+    url = "http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz";
+    sha256 = "0agpai89vvqmjkkkk2gpmxmphmdjhiq159b96r9gybvd1c1l0dds";
+  };
+
+  patches = [ ./0001-patch-missing-include.patch ];
+
+  unpackPhase = ''
+    mkdir -p ${name}
+
+    tar -xzf $src/Src/${name}-1.tar.gz \
+      -C ${name} --strip-components=1
+
+    sourceRoot=${name}
+  '';
+
+  buildInputs = [
+    autoconf
+    automake
+    glib
+    gnome2.gtk
+    gnome2.libglade
+    libtool
+    pkgconfig
+
+    cndrvcups-common
+  ];
+
+  # install directions based on arch PKGBUILD file
+  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
+
+  configurePhase = ''
+    for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3
+    do
+        pushd $_dir
+          autoreconf -fi
+          ./autogen.sh --prefix=$out --enable-progpath=$out/bin --disable-static
+        popd
+    done
+
+    pushd statusui
+      autoreconf -fi
+      CPPFLAGS=$(pkg-config --cflags libxml-2.0) \
+        LIBS='-lpthread -lgdk-x11-2.0 -lgobject-2.0 -lglib-2.0 -latk-1.0 -lgdk_pixbuf-2.0' \
+        ./autogen.sh --prefix=$out --disable-static
+    popd
+
+    pushd cngplp
+      autoreconf -fi
+      ./autogen.sh --prefix=$out --libdir=$out/lib
+    popd
+
+    pushd cngplp/files
+      autoreconf -fi
+      ./autogen.sh
+    popd
+  '';
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+
+    for _dir in driver ppd backend pstocapt pstocapt2 pstocapt3 statusui cngplp
+    do
+        pushd $_dir
+          make install DESTDIR=$out
+        popd
+    done
+
+    ##HACK: `make install` install files to wrong directory
+    cp -rv $out/$out/* $out
+    rm -r $out/nix
+
+    ##HACK: move files from $out/usr to $out
+    cp -rv $out/usr/* $out
+    rm -r $out/usr
+
+    install -dm755 $out/lib
+    install -c libs/libcaptfilter.so.1.0.0  $out/lib
+    install -c libs/libcaiocaptnet.so.1.0.0 $out/lib
+    install -c libs/libcncaptnpm.so.2.0.1   $out/lib
+    install -c -m 755 libs/libcnaccm.so.1.0 $out/lib
+
+    pushd $out/lib
+      ln -s libcaptfilter.so.1.0.0 libcaptfilter.so.1
+      ln -s libcaptfilter.so.1.0.0 libcaptfilter.so
+      ln -s libcaiocaptnet.so.1.0.0 libcaiocaptnet.so.1
+      ln -s libcaiocaptnet.so.1.0.0 libcaiocaptnet.so
+      ln -s libcncaptnpm.so.2.0.1 libcncaptnpm.so.2
+      ln -s libcncaptnpm.so.2.0.1 libcncaptnpm.so
+      ln -s libcnaccm.so.1.0 libcnaccm.so.1
+      ln -s libcnaccm.so.1.0 libcnaccm.so
+    popd
+
+    install -dm755 $out/bin
+    install -c libs/captdrv            $out/bin
+    install -c libs/captfilter         $out/bin
+    install -c libs/captmon/captmon    $out/bin
+    install -c libs/captmon2/captmon2  $out/bin
+    install -c libs/captemon/captmon*  $out/bin
+
+    ##FIXME: currently install x64 only, find the way to choose
+    install -c libs64/ccpd       $out/bin
+    install -c libs64/ccpdadmin  $out/bin
+    # install -c libs/ccpd       $out/bin
+    # install -c libs/ccpdadmin  $out/bin
+
+    install -dm755 $out/etc
+    install -c samples/ccpd.conf  $out/etc
+
+    install -dm755 $out/share/ccpd
+    install -c libs/ccpddata/CNA*L.BIN    $out/share/ccpd
+    install -c libs/ccpddata/CNA*LS.BIN   $out/share/ccpd
+    install -c libs/ccpddata/cnab6cl.bin  $out/share/ccpd
+    install -c libs/captemon/CNAC*.BIN    $out/share/ccpd
+
+    install -dm755 $out/share/captfilter
+    install -c libs/CnA*INK.DAT $out/share/captfilter
+
+    install -dm755 $out/share/captmon
+    install -c libs/captmon/msgtable.xml    $out/share/captmon
+    install -dm755 $out/share/captmon2
+    install -c libs/captmon2/msgtable2.xml  $out/share/captmon2
+    install -dm755 $out/share/captemon
+    install -c libs/captemon/msgtablelbp*   $out/share/captemon
+    install -c libs/captemon/msgtablecn*    $out/share/captemon
+    install -dm755 $out/share/caepcm
+    install -c -m 644 data/C*   $out/share/caepcm
+    install -dm755 $out/share/doc/capt-src
+    install -c -m 644 *capt*.txt $out/share/doc/capt-src
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Canon CAPT driver - capt module";
+  };
+}
diff --git a/pkgs/misc/drivers/canon-cups-capt/common.nix b/pkgs/misc/drivers/canon-cups-capt/common.nix
new file mode 100644
index 000000000000..62e8aeba07f0
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/common.nix
@@ -0,0 +1,127 @@
+{
+  stdenv, fetchzip,
+  autoconf,
+  automake,
+  glib,
+  gnome2,
+  libtool,
+  pkgconfig
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "cndrvcups-common";
+  version = "3.21";
+
+  src = fetchzip {
+    url = "http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz";
+    sha256 = "0agpai89vvqmjkkkk2gpmxmphmdjhiq159b96r9gybvd1c1l0dds";
+  };
+
+  unpackPhase = ''
+    mkdir -p ${name}
+
+    tar -xzf $src/Src/${name}-1.tar.gz \
+      -C ${name} --strip-components=1
+
+    sourceRoot=${name}
+  '';
+
+  buildInputs = [
+    autoconf
+    automake
+    glib
+    gnome2.gtk
+    gnome2.libglade
+    libtool
+    pkgconfig
+  ];
+
+  # install directions based on arch PKGBUILD file
+  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
+
+  configurePhase = ''
+    pushd buftool
+      autoreconf -fi
+      ./autogen.sh --prefix=$out --libdir=$out/lib
+    popd
+
+    pushd cngplp
+      autoreconf -fi
+      LIBS='-lgmodule-2.0 -lgtk-x11-2.0 -lglib-2.0 -lgobject-2.0'\
+        ./autogen.sh --prefix=$out --libdir=$out/lib
+    popd
+
+    pushd backend
+      autoreconf -fi
+      ./autogen.sh --prefix=$out --libdir=$out/lib
+    popd
+  '';
+
+  buildPhase = ''
+    make
+
+    pushd c3plmod_ipc
+      make
+    popd
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    for _dir in buftool cngplp backend
+    do
+        pushd $_dir
+          make install DESTDIR=$out
+        popd
+    done
+
+    pushd c3plmod_ipc
+      make install DESTDIR=$out LIBDIR=$out/lib
+    popd
+
+    ##HACK: `make install` install files to wrong directory
+    cp -rv $out/$out/* $out
+    rm -r $out/nix
+
+    ##HACK: move files from $out/usr to $out
+    cp -rv $out/usr/* $out
+    rm -r $out/usr
+
+    install -dm755 $out/bin
+    install -c -m 755 libs/c3pldrv $out/bin
+    install -dm755 $out/lib
+    install -c -m 755 libs/libcaiowrap.so.1.0.0   $out/lib
+    install -c -m 755 libs/libcaiousb.so.1.0.0    $out/lib
+    install -c -m 755 libs/libc3pl.so.0.0.1       $out/lib
+    install -c -m 755 libs/libcaepcm.so.1.0       $out/lib
+    install -c -m 755 libs/libColorGear.so.0.0.0  $out/lib
+    install -c -m 755 libs/libColorGearC.so.0.0.0 $out/lib
+    install -c -m 755 libs/libcanon_slim.so.1.0.0 $out/lib
+
+    pushd $out/lib
+      ln -s libc3pl.so.0.0.1 libc3pl.so.0
+      ln -s libc3pl.so.0.0.1 libc3pl.so
+      ln -s libcaepcm.so.1.0 libcaepcm.so.1
+      ln -s libcaepcm.so.1.0 libcaepcm.so
+      ln -s libcaiowrap.so.1.0.0 libcaiowrap.so.1
+      ln -s libcaiowrap.so.1.0.0 libcaiowrap.so
+      ln -s libcaiousb.so.1.0.0 libcaiousb.so.1
+      ln -s libcaiousb.so.1.0.0 libcaiousb.so
+      ln -s libcanonc3pl.so.1.0.0 libcanonc3pl.so.1
+      ln -s libcanonc3pl.so.1.0.0 libcanonc3pl.so
+      ln -s libcanon_slim.so.1.0.0 libcanon_slim.so.1
+      ln -s libcanon_slim.so.1.0.0 libcanon_slim.so
+      ln -s libColorGear.so.0.0.0 libColorGear.so.0
+      ln -s libColorGear.so.0.0.0 libColorGear.so
+      ln -s libColorGearC.so.0.0.0 libColorGearC.so.0
+      ln -s libColorGearC.so.0.0.0 libColorGearC.so
+    popd
+
+    install -dm755 $out/share/caepcm
+    install -c -m 644 data/*.ICC  $out/share/caepcm
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Canon CAPT driver - common module";
+  };
+}
diff --git a/pkgs/misc/drivers/canon-cups-capt/default.nix b/pkgs/misc/drivers/canon-cups-capt/default.nix
new file mode 100644
index 000000000000..3732f73c668e
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/default.nix
@@ -0,0 +1,78 @@
+{ stdenv, callPackage,
+  tree
+}:
+
+let
+  common = callPackage ./common.nix {};
+  capt = callPackage ./capt.nix { cndrvcups-common = common;};
+  doc = callPackage ./doc.nix {};
+in
+  stdenv.mkDerivation rec {
+    name = "${pname}-${version}";
+    pname = "capt-driverpack";
+    version = "2.71";
+
+    src = null;
+
+    patches = [ ./0002-add-ccpd-service.patch ];
+
+    buildInputs = [
+      common capt doc
+      tree
+    ];
+
+    # install directions based on arch PKGBUILD file
+    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
+
+    phases = [ "patchPhase" "installPhase" ];
+
+    installPhase = ''
+      set -ex
+
+      mkdir -p $out
+
+      ##NOTE: list output of `common` and `capt` for debugging
+      tree ${common} > $out/common_build.log
+      tree ${capt} > $out/capt_build.log
+      tree ${doc} > $out/doc_build.log
+
+      ##TODO: check how Nix's systemd works
+      ## Installation of the custom Arch Linux CCPD systemd service
+      substituteInPlace ccpd.service \
+        --replace ExecStart=/usr/bin/ccpd ExecStart=${capt}/bin/ccpd
+
+      install -dm755 $out/lib/systemd/system/
+      install -Dm664 ccpd.service $out/lib/systemd/system/ccpd.service
+
+      ###################################################################
+      ##FIXME: the problematic code collected here to be able to cache `capt.nix` build
+      ##       move the corresponding line back to where is should belong
+
+      ##FIXME: stuck with invalid group `lp`
+      # install -dm750 -o root -g lp $out/var/captmon/
+
+      ##FIXME: how to install a ppd to cups?, need to?
+      ##       capt's ppd files are in ${capt}/share/cups/model
+      # install -dm755 $out/share/ppd/cupsfilters/
+      # for _f in ${capt}/share/cups/model/CN*CAPT*.ppd; do
+      #   ln -s $_f $out/share/ppd/cupsfilters
+      # done
+    '';
+
+    meta = with stdenv.lib; {
+      description = "Canon CAPT driver pack";
+      homepage = https://global.canon;
+      maintainers = [ maintainers.wizzup ];
+      platforms = platforms.linux;
+
+      #NOTE: desc taken from : https://th.canon/th/support/0100459601/7
+      longDescription = ''
+        This CAPT printer driver provides printing functions for Canon LBP printers operating under the CUPS (Common Unix Printing System) environment, a printing system that functions on Linux operating systems.
+      '';
+
+      #FIXME: not sure about license
+      #       https://th.canon/en/support/0100459601/7
+      # license = licenses.gpl3Plus;
+    };
+
+  }
diff --git a/pkgs/misc/drivers/canon-cups-capt/doc.nix b/pkgs/misc/drivers/canon-cups-capt/doc.nix
new file mode 100644
index 000000000000..ce4c42a946b4
--- /dev/null
+++ b/pkgs/misc/drivers/canon-cups-capt/doc.nix
@@ -0,0 +1,35 @@
+{
+  stdenv, fetchzip
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "cndrvcups-doc";
+  version = "2.71";
+
+  src = fetchzip {
+    url = "http://gdlp01.c-wss.com/gds/6/0100004596/05/linux-capt-drv-v271-uken.tar.gz";
+    sha256 = "0agpai89vvqmjkkkk2gpmxmphmdjhiq159b96r9gybvd1c1l0dds";
+  };
+
+  postUnpack = "sourceRoot=\${sourceRoot}/Doc";
+
+  # install directions based on arch PKGBUILD file
+  # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=capt-src
+
+  installPhase = ''
+    mkdir -p $out
+
+    # Custom License
+    install -dm755 $out/share/licenses
+    install -Dm664 LICENSE-EN.txt $out/share/licenses/LICENSE-EN.txt
+
+    # Guide & README
+    install -Dm664 guide-capt-2.7xUK.tar.gz $out/share/doc/capt-src/guide-capt-2.7xUK.tar.gz
+    install -Dm664 README-capt-2.71UK.txt $out/share/doc/capt-src/README-capt-2.71UK.txt
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Canon CAPT driver - documentation module";
+  };
+}
