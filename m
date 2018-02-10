From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: set platforms to unix
Date: Sat, 10 Feb 2018 21:02:59 +0000
Message-ID: <34821.c364691851@nixpkgs.nixlore.dev>
In-Reply-To: <34821@nixpkgs.nixlore.dev>
References: <34821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34821#issuecomment-364691851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34821&attempt_id=ce4bc7ae-5289-4842-aec5-8cba90a0a617)

Partial log (click to expand)
```
build flags: -j1 -l1 SHELL=/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash
clang++ -c -pipe -stdlib=libc++ -flto -O2 -std=gnu++11 -Wall -W -fPIC -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_XML_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -isystem /nix/store/2l40hw909dsm5dvdxxrcljmzgq95klz2-xz-5.2.3-dev/include -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtWidgets.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtGui.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtConcurrent.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtXml.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtSql.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtNetwork.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtCore.framework/Headers -I. -I/nix/store/ay0bqamhjglkzmkv1yzmvxlzj35kvh9d-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/z2n53wrilhdkgib2xd2k5mw2iyg603lb-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I/nix/store/8v0fxcqf58n3hngb66x7z16cyz06yx7v-qtbase-5.10.0-dev/mkspecs/macx-clang -F/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib -o settings.o settings.cpp
clang++ -c -pipe -stdlib=libc++ -flto -O2 -std=gnu++11 -Wall -W -fPIC -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_XML_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -isystem /nix/store/2l40hw909dsm5dvdxxrcljmzgq95klz2-xz-5.2.3-dev/include -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtWidgets.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtGui.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtConcurrent.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtXml.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtSql.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtNetwork.framework/Headers -I/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib/QtCore.framework/Headers -I. -I/nix/store/ay0bqamhjglkzmkv1yzmvxlzj35kvh9d-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/z2n53wrilhdkgib2xd2k5mw2iyg603lb-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I/nix/store/8v0fxcqf58n3hngb66x7z16cyz06yx7v-qtbase-5.10.0-dev/mkspecs/macx-clang -F/nix/store/jvmzvvajdw373z0sp4mkmqgdbrfzbghz-qtbase-5.10.0/lib -o parser.o parser.cpp
parser.cpp:24:10: fatal error: 'uchar.h' file not found
#include <uchar.h>
         ^~~~~~~~~
1 error generated.
make: *** [Makefile:570: parser.o] Error 1
builder for '/nix/store/hwa3nq857jsj8zzhh9b0lm3yg21fzjbs-QMediathekView-2017-04-16.drv' failed with exit code 2
error: build of '/nix/store/hwa3nq857jsj8zzhh9b0lm3yg21fzjbs-QMediathekView-2017-04-16.drv' failed
```
