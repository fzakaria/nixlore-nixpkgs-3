From: "michaelforney" <michaelforney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtPrepareTool qmake function fails to locate perl scripts
Date: Fri, 20 Dec 2019 05:47:27 +0000
Message-ID: <76080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76080
X-GitHub-Login: michaelforney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The patched `qtPrepareTool` qmake function in the qt5.qtbase package fails to detect perl scripts (specifically `syncqt.pl`), causing a failure when trying to build qtwebengine manually.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p pkg-config qt5Full ffmpeg_4 libwebp libopus xorg.libX11 gperf bison python2 mesa libglvnd nss dbus fontconfig xorg.libXcomposite xorg.libXcursor xorg.libXi xorg.libXtst libjpeg git ninja`
2. `git clone --recursive https://code.qt.io/qt/qtwebengine.git && cd qtwebengine`
3. `qmake && make`

**Expected behavior**
The build completes successfully.

**Additional context**
After building gn, the build fails with the following error:
```
...
cd core/ && ( test -e Makefile || /nix/store/qys53np1vhsgz6qpg7vk8pn56wrjj6kf-qt-full-5.12.6/bin/qmake -o Makefile /home/michael/src/tmp/qtwebengine/src/core/core.pro ) && make -f Makefile 
make[2]: Entering directory '/home/michael/src/tmp/qtwebengine/src/core'
( test -e Makefile.core_headers || /nix/store/qys53np1vhsgz6qpg7vk8pn56wrjj6kf-qt-full-5.12.6/bin/qmake -o Makefile.core_headers /home/michael/src/tmp/qtwebengine/src/core/core_headers.pro ) && make -f Makefile.core_headers 
Project MESSAGE: -module QtWebEngineCore -version 6.0.0 -outdir /home/michael/src/tmp/qtwebengine -builddir /home/michael/src/tmp/qtwebengine /home/michael/src/tmp/qtwebengine
sh: -module: not found
Project ERROR: Failed to run: -module QtWebEngineCore -version 6.0.0 -outdir /home/michael/src/tmp/qtwebengine -builddir /home/michael/src/tmp/qtwebengine /home/michael/src/tmp/qtwebengine
make[2]: *** [Makefile:48: sub-core_headers-pro-make_first] Error 3
make[2]: Leaving directory '/home/michael/src/tmp/qtwebengine/src/core'
make[1]: *** [Makefile:78: sub-core-make_first] Error 2
make[1]: Leaving directory '/home/michael/src/tmp/qtwebengine/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
```

This is because `qtPrepareTool(QMAKE_SYNCQT, syncqt, , system)` is failing to find `syncqt.pl` on the system, and returns an empty string instead. This function is patched in nixpkgs here:
https://github.com/NixOS/nixpkgs/blob/2197fed076cf8b82f8cffeb676e9a025ce33e9b7/pkgs/development/libraries/qt-5/5.12/qtbase.patch.d/0003-qtbase-mkspecs.patch#L372-L384

The original (upstream) version the function checked that `syncqt.pl` existed in the QT_HOST_BINS directory. The patched version checks that `syncqt` exists in the user's path (which it doesn't), and then appends `.pl` to the result.

Instead, perhaps the function should be patched to run `command -v $$2.pl` if the result of `command -v $$2` is empty.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8+`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(michael): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
 - nixpkgs: `/home/michael/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76080
