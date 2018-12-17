From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt5: qtdeclarative pkg-config missing an include path
Date: Mon, 17 Dec 2018 22:40:02 +0000
Message-ID: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The pkg-config Cflags for qtdeclarative is missing `-I${includedir}`. It only has `-I${includedir}/QtQuick`. It appears that conventionally both of these paths appear in the include path, so that people write code like:
```
#include <QQmlParserStatus>
#include <QtQml/QQmlParserStatus>
```
where they can choose to put the "package" name in the include path.

qtbase already allows for this. The same problem may apply to all the other qt packages.

### Steps to reproduce

Note the Cflags in both files below:
```
➜  cat /nix/store/g6mfmwspn1n5gcryar0b8401fq6livsc-qtdeclarative-5.11.1-dev/lib/pkgconfig/Qt5Quick.pc
prefix=/nix/store/fsr4yhp9ks67bdrl24g34bh7vhvxv6a4-qtdeclarative-5.11.1
exec_prefix=/nix/store/lvxw5wal0flf1s1iqmrrnw33h6g7llky-qtdeclarative-5.11.1-bin
libdir=${prefix}/lib
includedir=/nix/store/g6mfmwspn1n5gcryar0b8401fq6livsc-qtdeclarative-5.11.1-dev/include


Name: Qt5 Quick
Description: Qt Quick module
Version: 5.11.1
Libs: -lQt5Quick 
Cflags: -DQT_QUICK_LIB -I${includedir}/QtQuick 
Requires: Qt5Core Qt5Gui Qt5Qml

➜  cat /nix/store/x2bdpznvin39baq9wif47ajcgf8in05w-qtbase-5.11.1-dev/lib/pkgconfig/Qt5Core.pc
prefix=/nix/store/azldmypwnamkxnm8hdggsf515i8x8b47-qtbase-5.11.1
exec_prefix=${prefix}
libdir=${prefix}/lib
includedir=/nix/store/x2bdpznvin39baq9wif47ajcgf8in05w-qtbase-5.11.1-dev/include

host_bins=/nix/store/x2bdpznvin39baq9wif47ajcgf8in05w-qtbase-5.11.1-dev/bin
qt_config=shared release c++11 c++14 c++1z concurrent dbus reduce_exports release_tools stl properties animation textcodec big_codecs codecs textdate datestring doubleconversion filesystemiterator filesystemwatcher gestures itemmodel proxymodel identityproxymodel library mimetype process statemachine regularexpression settings sharedmemory sortfilterproxymodel stringlistmodel systemsemaphore temporaryfile translation xmlstream xmlstreamreader xmlstreamwriter

Name: Qt5 Core
Description: Qt Core module
Version: 5.11.1
Libs: -L${libdir} -lQt5Core 
Cflags: -DQT_CORE_LIB -I${includedir}/QtCore -I${includedir}

```
## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(lukeworth): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/Users/lukeworth/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52457
