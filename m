From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT5: pkg-config files not installing on Mac
Date: Wed, 15 Nov 2017 03:19:24 +0000
Message-ID: <31685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31685
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

QT5 for MacOS is not installing the correct files for pkg-config to work:

macos:
```
$ ls $(nix-build '<nixpkgs>' -A qt5.qtbase.dev)/lib/pkgconfig
Qt5OpenGLExtensions.pc
```
linux:
```
$ ls $(nix-build '<nixpkgs>' -A qt5.qtbase.dev)/lib/pkgconfig
Qt5Concurrent.pc
Qt5Core.pc
Qt5DBus.pc
Qt5Gui.pc
Qt5Network.pc
Qt5OpenGLExtensions.pc
Qt5OpenGL.pc
Qt5PrintSupport.pc
Qt5Sql.pc
Qt5Test.pc
Qt5Widgets.pc
Qt5Xml.pc
```
/cc @ttuegel @acowley @j-hao

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31685
