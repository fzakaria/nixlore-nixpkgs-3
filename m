From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD fails to build due to a missing file
Date: Thu, 27 Feb 2020 23:29:28 +0000
Message-ID: <81220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81220
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
FreeCAD won't install. The build fails when compiling Debugger.cpp file with the following error message:

```
FAILED: src/Base/CMakeFiles/FreeCADBase.dir/Debugger.cpp.o 
/nix/store/1kn7fi3hhi33jms3113riyzwyn2yqpqd-gcc-wrapper-9.2.0/bin/g++  -DFreeCADBase_EXPORTS -DHAVE_CONFIG_H -DHAVE_SWIG=1 -DOCC_CONVERT_SIGNALS -DQT_CORE_LIB -DQT_NO_DEBUG -D_OCC64 -I. -Isrc -I../src -Isrc/Base -I../src/Base -I/nix/store/ja04f3cmapzb3f2mvjrb883bfqclsirq-python3-3.7.6/include/python3.7m -isystem /nix/store/wjkic7izq98ylyvqcmmni9apcgw70hmx-qtbase-5.12.7-dev/include/QtCore -isystem /nix/store/wjkic7izq98ylyvqcmmni9apcgw70hmx-qtbase-5.12.7-dev/./mkspecs/linux-g++ -Wall -Wextra -Wno-write-strings  -std=c++11 -D_OCC64 -O3 -DNDEBUG -fPIC   -pthread -I/nix/store/a2b0msxlip367j4fc9dcsgpcl4xmdysh-openmpi-4.0.2/include -fPIC -MD -MT src/Base/CMakeFiles/FreeCADBase.dir/Debugger.cpp.o -MF src/Base/CMakeFiles/FreeCADBase.dir/Debugger.cpp.o.d -o src/Base/CMakeFiles/FreeCADBase.dir/Debugger.cpp.o -c ../src/Base/Debugger.cpp
../src/Base/Debugger.cpp:80:10: fatal error: moc_Debugger.cpp: No such file or directory
   80 | #include "moc_Debugger.cpp"
      |          ^~~~~~~~~~~~~~~~~~
compilation terminated.
```

It was building just fine a month ago or so.

**To Reproduce**
Steps to reproduce the behavior:
1. Install FreeCAD.

**Expected behavior**
FreeCAD gets installed without any errors.

**Metadata**
Result of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.6, NixOS, 20.09pre214772.55beed9922c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre214772.55beed9922c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- freecad
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81220
