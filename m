From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidsdk fails on unstable
Date: Sat, 08 Apr 2017 19:42:21 +0000
Message-ID: <24753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24753
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

androidsdk fails on unstable
```
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c crc.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c rawread.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c encname.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c resource.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c match.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c timefn.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c rdwrfn.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c consio.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c options.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c errhnd.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c rarvm.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c secpassword.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c rijndael.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c getbits.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c sha1.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c sha256.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c blake2s.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c hash.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c extinfo.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c extract.cpp

  inflating: x86/kernel-qemu         
  inflating: x86/kernel-ranchu       
  inflating: x86/build.prop          
building path(s) ‘/nix/store/id3c3c8xmz0ak2z9dwh4nm54hg988djy-desktops’
tar: Skipping to next header

bzip2: Data integrity error when decompressing.
        Input file = (stdin), output file = (stdout)

It is possible that the compressed file(s) have become corrupted.
You can use the -tvv option to test integrity of such files.

You can use the `bzip2recover' program to attempt to recover
data from undamaged sections of corrupted files.

tar: Child returned status 2
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/kpbklzz7nma2m14vmdw57z9iwwpajx98-VirtualBox-5.1.18.tar.bz2
g++ -c -pipe -O2 -std=gnu++11 -Wall -W -D_REENTRANT -fPIC -DHAVE_QT5 -DHAVE_X11 -DRESOURCES_DIR=\"/nix/store/jhj7zcpl71f7dvmr1bg764lq7zp7cwnr-QuiteRSS-0.18.4/share/quiterss\" -DQT_NO_DEBUG -DQT_WEBKITWIDGETS_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_WEBKIT_LIB -DQT_MULTIMEDIA_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_XML_LIB -DQT_SQL_LIB -DQT_CORE_LIB -D_REENTRANT -I. -Isrc -Isrc/application -Isrc/common -Isrc/main -Isrc/database -Isrc/downloads -Isrc/feedsview -Isrc/newsfilters -Isrc/newsview -Isrc/notifications -Isrc/plugins -Isrc/adblock -Isrc/network -Isrc/webview -I3rdparty/qtsingleapplication -I3rdparty/qftp -I3rdparty -I3rdparty/sqlitex -Ilang -I3rdparty/qupzilla -isystem /nix/store/xz03qhkfcdbjqg8ws9lp0q46i2n6d616-sqlite-3.17.0-dev/include -I__nix_qt5__/include -I__nix_qt5__/include/QtWebKitWidgets -I__nix_qt5__/include/QtPrintSupport -I__nix_qt5__/include/QtWidgets -I__nix_qt5__/include/QtWebKit -I__nix_qt5__/include/QtMultimedia -I__nix_qt5__/include/QtGui -I__nix_qt5__/include/QtNetwork -I__nix_qt5__/include/QtXml -I__nix_qt5__/include/QtSql -I__nix_qt5__/include/QtCore -Irelease/moc -isystem /nix/store/cxar63s44ypjv24cvam4gxa1hmnrzw2a-mesa-noglu-17.0.3-dev/include -I. -isystem /nix/store/psqd278knfvpkif85lr1mixinhqb10i9-glib-2.50.3-dev/include/glib-2.0 -I/nix/store/hsqi48x55vxl9xxf3q3am7cv7jzm45q9-glib-2.50.3/lib/glib-2.0/include -I/nix/store/pjkby530hzwbdi1bm1cfpx39pmifyxyx-libpulseaudio-10.0-dev/include -I__nix_qt5__/mkspecs/linux-g++ -o release/obj/optionsdialog.o src/optionsdialog.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c volume.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c list.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c find.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c unpack.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c headers.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c threadpool.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c rs16.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c cmddata.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c ui.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c filestr.cpp
c++  -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DUNRAR -c recvol.cpp
builder for ‘/nix/store/c3fzkihcgc6cyjmgs3f96jsrp87677ny-virtualbox-5.1.18.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/vjnfnwk8vxr0qigjr8jf41iazi3zh6hw-nixos-system-subi-17.09pre105156.3f00bce59b.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/vjnfnwk8vxr0qigjr8jf41iazi3zh6hw-nixos-system-subi-17.09pre105156.3f00bce59b.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.03.904.645137cdc9 (Gorilla)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre105156.3f00bce59b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24753
