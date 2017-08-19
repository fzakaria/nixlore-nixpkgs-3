From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt4 build fails during installPhase [Darwin]
Date: Sat, 19 Aug 2017 00:27:38 +0000
Message-ID: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
qt4 fails during the install phase
[[hydra](https://hydra.nixos.org/build/58837766)]
```
make[1]: Entering directory '/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/src/corelib'
make -f Makefile.Release install
make[2]: Entering directory '/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/src/corelib'
"/nix/store/yc00923s1wacd726fwf5yn9nkxbkfkxy-qt-4.8.7/lib/QtCore.framework/Contents/MacOS/QtCore"
/nix/store/p436632iqmvvzn2m0rg5wj270xr9niap-bash-4.4-p12/bin/bash: /nix/store/yc00923s1wacd726fwf5yn9nkxbkfkxy-qt-4.8.7/lib/QtCore.framework/Contents/MacOS/QtCore: No such file or directory
make[2]: *** [Makefile.Release:29195: install_target] Error 127
make[2]: Leaving directory '/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/src/corelib'
make[1]: *** [Makefile:46: release-install] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/src/corelib'
make: *** [Makefile:226: sub-corelib-install_subtargets-ordered] Error 2
note: keeping build directory ‘/private/tmp/nix-build-qt-4.8.7.drv-0’
builder for ‘/nix/store/kb7j85g6h8458a93rp0bvhfgaczphdc7-qt-4.8.7.drv’ failed with exit code 2
error: build of ‘/nix/store/kb7j85g6h8458a93rp0bvhfgaczphdc7-qt-4.8.7.drv’ failed
```
The file in question is built but the install phase seems to be depending on the nix-store location before it is copied there.
```
ls /private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/lib
...
QtCore.framework
...
```
There also seem to be a few possibly erroneous file deletions by the build system:
```
rm -f QtCore QtCore.framework/QtCore ../../lib/QtCore.framework/QtCore
...
mv -f QtCore ../../lib/QtCore.framework/Versions/4/QtCore
ln -s Versions/4/QtCore ../../lib/QtCore.framework/QtCore
rm -f ../../lib/QtCore.framework/Versions/Current
ln -s 4 ../../lib/QtCore.framework/Versions/Current
...
```
### Steps to reproduce
`nix-build '<nixpkgs>' -A qt4 -K`

## Technical details

* System: (MacOS 10.11)
* Nix version: (`1.11.13`)
* Nixpkgs version: (`17.09pre-git`)
* Sandboxing enabled: (`relaxed`)

@vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28385
