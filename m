From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "megasync: init at 3.7.1.0 (#53126)"
Date: Sat, 09 Feb 2019 01:17:46 +0000
Message-ID: <55467.patch.2d9c747dc01c@nixpkgs.nixlore.dev>
In-Reply-To: <55467@nixpkgs.nixlore.dev>
References: <55467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55467/commits/2d9c747dc01cb5426902987257ad019fafdfbf94
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7a1d22c6008a73fd57a7178904b84cff8b61f93f.
---
 pkgs/applications/misc/megasync/default.nix | 129 --------------------
 pkgs/top-level/all-packages.nix             |   2 -
 2 files changed, 131 deletions(-)
 delete mode 100644 pkgs/applications/misc/megasync/default.nix

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
deleted file mode 100644
index c0162ae729f0..000000000000
--- a/pkgs/applications/misc/megasync/default.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{ stdenv
-, autoconf
-, automake
-, bash
-, bashInteractive
-, c-ares
-, cryptopp
-, curl
-, doxygen
-, freeimage
-, fetchFromGitHub
-, hicolor-icon-theme
-, libmediainfo
-, libraw
-, libsodium
-, libtool
-, libuv
-, libzen
-, lsb-release
-, makeDesktopItem
-, pkgconfig
-, qt5
-, readline
-, sqlite
-, swig
-, unzip
-, wget }:
-
-stdenv.mkDerivation rec {
-  name = "megasync-${version}";
-  version = "3.7.1.0";
-
-  src = fetchFromGitHub {
-    owner = "meganz";
-    repo = "MEGAsync";
-    rev = "v${version}_Linux";
-    sha256 = "1spw2xc3m02rxljdv8z3zm8a3yyrk4a355q81zgh84jwkfds9qjy";
-    fetchSubmodules = true;
-  };
-  
-  desktopItem = makeDesktopItem {
-    name = "megasync";
-    exec = "megasync";
-    icon = "megasync";
-    comment = meta.description;
-    desktopName = "MEGASync";
-    genericName = "File Synchronizer";
-    categories = "Network;FileTransfer;";
-    startupNotify = "false";
-  };
-
-  nativeBuildInputs = [ 
-    doxygen
-    libsodium
-    lsb-release
-    qt5.qmake
-    qt5.qttools
-    swig
-  ];
-  buildInputs = [ 
-    autoconf
-    automake
-    bash
-    c-ares
-    cryptopp
-    curl
-    freeimage
-    hicolor-icon-theme
-    libmediainfo
-    libraw
-    libtool
-    libuv
-    libzen
-    pkgconfig
-    qt5.qtbase
-    qt5.qtsvg
-    sqlite
-    unzip
-    wget 
-  ];
-  
-  patchPhase = ''
-    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh  \) ); do
-      substituteInPlace "$file" \
-        --replace "/bin/bash" "${bashInteractive}/bin/bash"
-    done
-  '';
-  
-  configurePhase = ''
-    cd src/MEGASync/mega
-    ./autogen.sh
-    ./configure \
-        --disable-examples \
-        --disable-java \
-        --disable-php \
-        --disable-python \
-        --enable-chat \
-        --with-cares \
-        --with-cryptopp \
-        --with-curl \
-        --with-sodium \
-        --with-sqlite \
-        --with-zlib \
-        --without-freeimage \
-        --without-termcap \
-        --without-ffmpeg
-    cd ../..
-  '';
-  
-  buildPhase = ''
-    qmake CONFIG+="release" MEGA.pro
-    lrelease MEGASync/MEGASync.pro
-    make -j $NIX_BUILD_CORES
-  '';
-  
-  installPhase = ''
-    mkdir -p $out/share/icons
-    install -Dm 755 MEGASync/megasync $out/bin/megasync
-    cp -r ${desktopItem}/share/applications $out/share
-    cp MEGASync/gui/images/uptodate.svg $out/share/icons/megasync.svg
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
-    homepage    = https://mega.nz/;
-    license     = licenses.free;
-    platforms   = [ "i686-linux" "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26246de9ba08..b0513ce3b292 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4152,8 +4152,6 @@ in
   megacli = callPackage ../tools/misc/megacli { };
 
   megatools = callPackage ../tools/networking/megatools { };
-  
-  megasync = callPackage ../applications/misc/megasync { };
 
   memo = callPackage ../applications/misc/memo { };
 
