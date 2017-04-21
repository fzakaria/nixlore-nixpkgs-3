From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] albert: 0.10.2 -> 0.11.1
Date: Fri, 21 Apr 2017 11:46:27 +0000
Message-ID: <25083.c296169899@nixpkgs.nixlore.dev>
In-Reply-To: <25083@nixpkgs.nixlore.dev>
References: <25083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25083#issuecomment-296169899
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`albert-0.11.1` fails to compile on NixOS unstable:

```
[...]
Scanning dependencies of target albert
[ 28%] Building CXX object src/application/CMakeFiles/albert.dir/main.cpp.o
[ 29%] Linking CXX executable ../../bin/albert
/nix/store/8yb0smqwyf3da339b5kjhw8vwlslrdp0-binutils-2.28/bin/ld: warning: libglobalshortcut.so, needed by ../../lib/libalbertcore.so, not found (try using -rpath or -rpath-link)
/nix/store/8yb0smqwyf3da339b5kjhw8vwlslrdp0-binutils-2.28/bin/ld: warning: libxdg.so, needed by ../../lib/libalbertcore.so, not found (try using -rpath or -rpath-link)
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::unregisterHotkey(int)'
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::hotKeyPressed()'
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::HotkeyManager(QObject*)'
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::registerHotkey(QString const&)'
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::staticMetaObject'
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::~HotkeyManager()'
../../lib/libalbertcore.so: undefined reference to `XdgIconLookup::iconPath(QString, QString)'
../../lib/libalbertcore.so: undefined reference to `HotkeyManager::registerHotkey(int)'
collect2: error: ld returned 1 exit status
make[2]: *** [src/application/CMakeFiles/albert.dir/build.make:96: bin/albert] Error 1
make[1]: *** [CMakeFiles/Makefile2:86: src/application/CMakeFiles/albert.dir/all] Error 2
make: *** [Makefile:128: all] Error 2
```

It seems related to https://github.com/albertlauncher/albert/issues/437 and https://github.com/albertlauncher/albert/pull/442.

Help is needed to fix this.

/cc @ericsagnes @PierreR
