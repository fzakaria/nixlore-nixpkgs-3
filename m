From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.2.0 -> 1.2.1
Date: Sat, 12 Mar 2016 12:51:13 +0000
Message-ID: <13851.c195735068@nixpkgs.nixlore.dev>
In-Reply-To: <13851@nixpkgs.nixlore.dev>
References: <13851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13851#issuecomment-195735068
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it's directly related to the change but I've got this:

```
g++ -c -include .pch/Qt5Widgets -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -std=c++0x -fno-exceptions -Wall -W -D_REENTRANT -fPIC -DQT_NO_MTDEV -DQT_NO_TSLIB -DQT_NO_LIBINPUT -DQT_NO_USING_NAMESPACE -DQT_BUILD_WIDGETS_LIB -DQT_BUILDING_QT -DQT_NO_CAST_TO_ASCII -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_STYLE_MAC -DQT_NO_STYLE_WINDOWSVISTA -DQT_NO_STYLE_WINDOWSXP -DQT_NO_STYLE_GTK -DQT_NO_STYLE_WINDOWSCE -DQT_NO_STYLE_WINDOWSMOBILE -DQT_NO_STYLE_ANDROID -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I../../include -I../../include/QtWidgets -I../../include/QtWidgets/5.5.1 -I../../include/QtWidgets/5.5.1/QtWidgets -Idialogs -I.uic -I../../include/QtCore/5.5.1 -I../../include/QtCore/5.5.1/QtCore -I../../include/QtGui/5.5.1 -I../../include/QtGui/5.5.1/QtGui -I../../include/QtGui -I../../include/QtCore -I.moc -isystem /nix/store/130nf1yrgs40qpm5xfpl56hhjbzalxmy-mesa-noglu-11.1.1/include -I../../mkspecs/linux-g++ -o .obj/qdialog.o dialogs/qdialog.cpp
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/d9hjgj3yas4kfvazz5x2winrgcgmz8v4-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/tmp/nix-build-sway-git-2016-02-08.drv-0/sway-16e904634c65128610537bed7fcb16ac3bb45165/build/bin/sway.1.xml" returned non-zero exit status 5
CMakeFiles/man.dir/build.make:61: recipe for target 'bin/sway.1' failed
make[2]: *** [bin/sway.1] Error 1
CMakeFiles/Makefile2:67: recipe for target 'CMakeFiles/man.dir/all' failed
make[1]: *** [CMakeFiles/man.dir/all] Error 2
Makefile:127: recipe for target 'all' failed
make: *** [all] Error 2
[ 17%] Linking C static library ../../lib/libchck-atlas.a
builder for ‘/nix/store/x8ld0aap537kr738ba2prqlp6b5xcyzl-sway-git-2016-02-08.drv’ failed with exit code 2
error: build of ‘/nix/store/x8ld0aap537kr738ba2prqlp6b5xcyzl-sway-git-2016-02-08.drv’ failed
```
