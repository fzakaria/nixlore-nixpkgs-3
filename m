From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix QML designer in Qt Creator
Date: Tue, 13 Feb 2018 14:39:30 +0000
Message-ID: <34929.c365285735@nixpkgs.nixlore.dev>
In-Reply-To: <34929@nixpkgs.nixlore.dev>
References: <34929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34929#issuecomment-365285735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34929&attempt_id=4a60dd7e-5a3f-4749-903e-4234bf292d04)

Partial log (click to expand)
```
g++ -c -pipe -Wno-noexcept-type -O2 -std=gnu++1y -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -D'RELATIVE_PLUGIN_PATH="../lib/qtcreator/plugins"' -D'RELATIVE_LIBEXEC_PATH="../libexec/qtcreator"' -D'RELATIVE_DATA_PATH="../share/qtcreator"' -D'RELATIVE_DOC_PATH="../share/doc/qtcreator"' -DIDE_LIBRARY_BASENAME=\"lib\" -DQT_CREATOR -DQT_NO_CAST_TO_ASCII -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_USE_FAST_OPERATOR_PLUS -DQT_USE_FAST_CONCATENATION -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I../../../src -I../../../src -I../../libs -I/tmp/nix-build-qtcreator-4.5.0.drv-0/qt-creator-opensource-src-4.5.0/tools -I../../plugins -I../../libs/3rdparty -I. -isystem /nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/include/QtWidgets -isystem /nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/include/QtGui -isystem /nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/include/QtConcurrent -isystem /nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/include/QtNetwork -isystem /nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/include/QtCore -I.moc/release-shared -isystem /nix/store/kq4wn73vwrrskvyxdkqik00f5g2fms11-mesa-noglu-17.3.3-dev/include -I.uic -I/nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/mkspecs/linux-g++ -o .obj/release-shared/moc_subversionsubmiteditor.o .moc/release-shared/moc_subversionsubmiteditor.cpp
rm -f libSubversion.so
g++ -Wl,-z,origin '-Wl,-rpath,$ORIGIN:$ORIGIN/..:$ORIGIN/../lib/qtcreator' -Wl,--no-undefined -Wl,-O1 -Wl,-rpath,/nix/store/lc14313s5cnzpmzwmfkd3is9xjqgfi4p-qtbase-5.10.0/lib -shared -Wl,-soname,libSubversion.so -o libSubversion.so .obj/release-shared/annotationhighlighter.o .obj/release-shared/subversionplugin.o .obj/release-shared/subversionclient.o .obj/release-shared/subversioncontrol.o .obj/release-shared/settingspage.o .obj/release-shared/subversioneditor.o .obj/release-shared/subversionsubmiteditor.o .obj/release-shared/subversionsettings.o .obj/release-shared/moc_annotationhighlighter.o .obj/release-shared/moc_subversionplugin.o .obj/release-shared/moc_subversionclient.o .obj/release-shared/moc_subversioncontrol.o .obj/release-shared/moc_settingspage.o .obj/release-shared/moc_subversioneditor.o .obj/release-shared/moc_subversionsubmiteditor.o  -L/nix/store/i7zgfnqikkn1xyq26amh21f20dikjhwc-mesa-noglu-17.3.3/lib -L/tmp/nix-build-qtcreator-4.5.0.drv-0/qt-creator-opensource-src-4.5.0/lib/qtcreator -L/tmp/nix-build-qtcreator-4.5.0.drv-0/qt-creator-opensource-src-4.5.0/lib/qtcreator/plugins -lTextEditor -lCore -lVcsBase -lDiffEditor -lProjectExplorer -lCppTools -lAggregation -lQtcSsh -lCPlusPlus -lExtensionSystem -lUtils -L/nix/store/lc14313s5cnzpmzwmfkd3is9xjqgfi4p-qtbase-5.10.0/lib -lQt5Widgets -L/lib -lQt5Gui -lQt5Concurrent -lQt5Network -lQt5Core -lGL -lpthread  
mv -f libSubversion.so ../../../lib/qtcreator/plugins/ 
make[3]: Leaving directory '/tmp/nix-build-qtcreator-4.5.0.drv-0/qt-creator-opensource-src-4.5.0/src/plugins/subversion'
cd git/ && ( test -e Makefile || /nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/bin/qmake -o Makefile /tmp/nix-build-qtcreator-4.5.0.drv-0/qt-creator-opensource-src-4.5.0/src/plugins/git/git.pro PREFIX=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0 NIX_OUTPUT_OUT=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0 NIX_OUTPUT_DEV=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0 NIX_OUTPUT_BIN=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0 NIX_OUTPUT_DOC=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0/share/doc/qt-5.10 NIX_OUTPUT_QML=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0/lib/qt-5.10/qml NIX_OUTPUT_PLUGIN=/nix/store/1xr9w9582704dp5hlsgcj19s4c8ks095-qtcreator-4.5.0/lib/qt-5.10/plugins QMAKE_LRELEASE=/nix/store/678yhn73c8455hc967w9g1qmjay59d3d-qttools-5.10.0-dev/bin/lrelease ) && make -f Makefile 
make[3]: Entering directory '/tmp/nix-build-qtcreator-4.5.0.drv-0/qt-creator-opensource-src-4.5.0/src/plugins/git'
/nix/store/nm28c518xfkgg778nzr1z3sgyy2v85pv-qtbase-5.10.0-dev/bin/uic -no-stringliteral changeselectiondialog.ui -o .uic/ui_changeselectiondialog.h
building of ‘/nix/store/1m616fd6khrsy554dl0yxadkwnp6rwdf-qtcreator-4.5.0.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/1m616fd6khrsy554dl0yxadkwnp6rwdf-qtcreator-4.5.0.drv’ failed
```
