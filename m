From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: Fix qt4 build
Date: Wed, 23 Oct 2019 15:06:21 +0000
Message-ID: <71646.c545489150@nixpkgs.nixlore.dev>
In-Reply-To: <71646@nixpkgs.nixlore.dev>
References: <71646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71646#issuecomment-545489150
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, maybe backporting this fix wasn't even necessary. Building QGIS on the `release-19.09` and `master` branch fails due to a _different_ derivation (**Python** package `qscintilla`) refusing to build with
```
error: Package ‘python3.7-qscintilla-2.9.4’ in /home/das-g/dev/nixos/nixpkgs/pkgs/development/python-modules/qscintilla-qt5/default.nix:36 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
When I remove `broken = true;`, it fails with
```
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWidgets/qwidget.sip:28:10: fatal error: qwidget.h: No such file or directory
 #include <qwidget.h>
          ^~~~~~~~~~~
```
full output (click to expand)
```
these derivations will be built:
  /nix/store/zf8bk5msiglxw8qv97jh3pz7j99yvpri-python3.7-qscintilla-2.9.4.drv
  /nix/store/svkyv6la5vz9w4h705fk1ms2zcjc5d99-qgis-unwrapped-3.8.0.drv
  /nix/store/iap3w2i5cswwjd05zfwfh4c8wwh4w13w-qgis-3.8.0.drv
building '/nix/store/zf8bk5msiglxw8qv97jh3pz7j99yvpri-python3.7-qscintilla-2.9.4.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
unpacking sources
unpacking source archive /nix/store/7imkmyxwg710gx6dlj3n86rkdyw6yp8l-QScintilla_gpl-2.9.4.zip
source root is QScintilla_gpl-2.9.4
setting SOURCE_DATE_EPOCH to timestamp 1482706914 of file QScintilla_gpl-2.9.4/example-Qt4Qt5/mainwindow.h
patching sources
configuring
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/bin:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5/uic:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5/uic/Compiler:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5/uic/Loader:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5/uic/port_v2:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5/uic/port_v3:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5/uic/widget-plugins:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/PyQt5-5.13.0.dist-info:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/dbus:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/lib/python3.7/site-packages/dbus/mainloop:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/Enginio:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QAxContainer:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtAndroidExtras:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtBluetooth:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtCore:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtDBus:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtDesigner:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtGui:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtHelp:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtLocation:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtMacExtras:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtMultimedia:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtMultimediaWidgets:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtNetwork:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtNetworkAuth:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtNfc:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtOpenGL:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtPositioning:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtPrintSupport:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtQml:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtQuick:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtQuickWidgets:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtRemoteObjects:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtSensors:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtSerialPort:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtSql:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtSvg:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtTest:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWebChannel:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWebKit:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWebKitWidgets:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWebSockets:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWidgets:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWinExtras:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtX11Extras:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtXml:
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtXmlPatterns:
Configuring QScintilla 2.9.4...
QScintilla 2.9.4 is being used.
The QScintilla .sip files will be installed in
/nix/store/ws4dkivrzmkxmkk9q33wmam2agvwd4fv-python3.7-qscintilla-2.9.4/share/sip/PyQt5.
QScintilla will be installed in
/nix/store/ws4dkivrzmkxmkk9q33wmam2agvwd4fv-python3.7-qscintilla-2.9.4/lib/python3.7/site-packages/PyQt5.
PyQt 5.13.0 is being used.
Qt 5.12.3 is being used.
sip 4.19.18 is being used.
The sip executable is
/nix/store/w669p1cyvcf22pphdkqbjqw4b1vs0mjw-python3.7-sip-4.19.18/bin/sip.
QScintilla is being built with 'protected' redefined as 'public'.
The PEP 484 stubs will be installed in
/nix/store/ws4dkivrzmkxmkk9q33wmam2agvwd4fv-python3.7-qscintilla-2.9.4/lib/python3.7/site-packages/PyQt5.
The QScintilla API file will be installed in
/nix/store/ws4dkivrzmkxmkk9q33wmam2agvwd4fv-python3.7-qscintilla-2.9.4/api/python3.7/api/python.
Generating the C++ source for the Qsci module...
Generating the .pro file for the Qsci module...
Generating the QScintilla API file...
Generating the top-level .pro file...
Generating the Makefiles...
no configure script, doing nothing
building
build flags: SHELL=/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash
cd Qsci/ && ( test -e Makefile || /nix/store/pljfpqw4jlfpnsw9r9dnl3kfg93i36s0-qtbase-5.12.3-dev/bin/qmake -o Makefile /build/QScintilla_gpl-2.9.4/Python/Qsci/Qsci.pro ) && make -f Makefile
make[1]: Entering directory '/build/QScintilla_gpl-2.9.4/Python/Qsci'
g++ -c -pipe -fno-exceptions -O2 -Wall -W -D_REENTRANT -fPIC -DSIP_PROTECTED_IS_PUBLIC -Dprotected=public -DQT_NO_DEBUG -DQT_PLUGIN -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/qffwi2748pfm94gd3f5jphillqwdwfr0-qscintilla-qt5-2.9.4/include -I/nix/store/w669p1cyvcf22pphdkqbjqw4b1vs0mjw-python3.7-sip-4.19.18/include -isystem /nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/include/python3.7m -I/nix/store/pljfpqw4jlfpnsw9r9dnl3kfg93i36s0-qtbase-5.12.3-dev/include -I/nix/store/pljfpqw4jlfpnsw9r9dnl3kfg93i36s0-qtbase-5.12.3-dev/include/QtGui -I/nix/store/pljfpqw4jlfpnsw9r9dnl3kfg93i36s0-qtbase-5.12.3-dev/include/QtCore -I. -I/nix/store/bfdg1270vc8y55c7fmqp2dsjwpmnbckv-mesa-19.1.5-dev/include -I/nix/store/pljfpqw4jlfpnsw9r9dnl3kfg93i36s0-qtbase-5.12.3-dev/mkspecs/linux-g++ -o sipQscicmodule.o sipQscicmodule.cpp
/nix/store/c6y4kgbrk9fk2azcvm6b16631hffa5ny-python3.7-pyqt-5.13.0/share/sip/PyQt5/QtWidgets/qwidget.sip:28:10: fatal error: qwidget.h: No such file or directory
 #include <qwidget.h>
          ^~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:615: sipQscicmodule.o] Error 1
make[1]: Leaving directory '/build/QScintilla_gpl-2.9.4/Python/Qsci'
make: *** [Makefile:47: sub-Qsci-make_first-ordered] Error 2
builder for '/nix/store/zf8bk5msiglxw8qv97jh3pz7j99yvpri-python3.7-qscintilla-2.9.4.drv' failed with exit code 2
cannot build derivation '/nix/store/iap3w2i5cswwjd05zfwfh4c8wwh4w13w-qgis-3.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iap3w2i5cswwjd05zfwfh4c8wwh4w13w-qgis-3.8.0.drv' failed
```
How should I handle that @lsix? I don't know how to fix it. Should I file an issue?
