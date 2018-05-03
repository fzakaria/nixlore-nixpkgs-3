From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qscintilla-qt4 and tortoisehg 4.5.2 fail to build
Date: Thu, 03 May 2018 07:49:25 +0000
Message-ID: <39909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39909
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upgrade via `nix-env -u` fails, because tortoisehg-4.5.2 / qscintilla-qt4 cause an compile-error and so cannot be built.

### Steps to reproduce

Use `nix-env -u` on a system with installed tortoisehg-4.5 or `nix-env -i tortoisehg-4.5.2`.
Results:
```
replacing old 'tortoisehg-4.5'
installing 'tortoisehg-4.5.2'
these derivations will be built:
  /nix/store/ffr7wnxi538y7891lc8xmibxin5h8fww-qscintilla-qt4-2.10.3.drv
  /nix/store/mv0f3ryjaw3dc01jx4cy1ss265z8y4w0-python2.7-qscintilla-2.10.3.drv
  /nix/store/0p2d3qw4iv2vi7z105fipvk538fvqxw0-tortoisehg-4.5.2.drv
building '/nix/store/ffr7wnxi538y7891lc8xmibxin5h8fww-qscintilla-qt4-2.10.3.drv'...
unpacking sources
unpacking source archive /nix/store/aslzqk4pyf28914az5r4c8y0gfm8zsz7-QScintilla_gpl-2.10.3.zip
source root is QScintilla_gpl-2.10.3
setting SOURCE_DATE_EPOCH to timestamp 1519728662 of file QScintilla_gpl-2.10.3/example-Qt4Qt5/mainwindow.h
patching sources
configuring
building
build flags: -j1 -l1 SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -D_REENTRANT -w -fPIC -DQSCINTILLA_MAKE_DLL -DSCINTILLA_QT -DSCI_LEXER -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -DQT_SHARED -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/share/qt-4.8.7/mkspecs/linux-g++ -I. -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/include/QtCore -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/include/QtGui -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/include -I. -I../include -I../lexlib -I../src -I. -o qsciscintilla.o qsciscintilla.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -D_REENTRANT -w -fPIC -DQSCINTILLA_MAKE_DLL -DSCINTILLA_QT -DSCI_LEXER -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -DQT_SHARED -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/share/qt-4.8.7/mkspecs/linux-g++ -I. -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/include/QtCore -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/include/QtGui -I/nix/store/c2jlvlhyjjraa7743l4x14a3crqwjfby-qt-4.8.7/include -I. -I../include -I../lexlib -I../src -I. -o qsciscintillabase.o qsciscintillabase.cpp
In file included from qsciscintillabase.cpp:41:0:
SciAccessibility.h:80:11: error: expected ';' at end of member declaration
     void *interface_cast(QAccessible::InterfaceType t);
           ^~~~~~~~~~~~~~
SciAccessibility.h:80:53: error: expected ')' before 't'
     void *interface_cast(QAccessible::InterfaceType t);
                                                     ^
make: *** [Makefile:988: qsciscintillabase.o] Error 1
builder for '/nix/store/ffr7wnxi538y7891lc8xmibxin5h8fww-qscintilla-qt4-2.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/mv0f3ryjaw3dc01jx4cy1ss265z8y4w0-python2.7-qscintilla-2.10.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0p2d3qw4iv2vi7z105fipvk538fvqxw0-tortoisehg-4.5.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0p2d3qw4iv2vi7z105fipvk538fvqxw0-tortoisehg-4.5.2.drv' failed
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132229.7cbf6ca1c84 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(user): `"nixos-17.09-17.09, nixpkgs"`
 - channels(root): `"nixos-18.03.132229.7cbf6ca1c84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39909
