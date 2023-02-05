From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Sun, 05 Feb 2023 14:49:17 +0000
Message-ID: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230205144917.Yad5A2OQhMHvAs6o3wU7DGq5lCFE6TiTSFs0aocLlqE@z>

_**Workaround**_

See https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-3084119783

Add `QT_TOOL.lrelease.binary=${lib.getExe' qttools "lrelease"}` to qmakeFlags.

### Describe the bug
When using Qt6's `qmake` to build a project that compiles its localisation with ~ this QMake code
```pro
TRANSLATIONS += lang_fr.ts
CONFIG += lrelease
```
compilation fails due to `qmake` emitting the wrong path to `lrelease`:
```
make[1]: Entering directory '/build/source/BambooTracker'
/nix/store/axbwbk9697fzj4akqajbh1sw653c72yl-qtbase-6.4.2-dev/bin/lrelease lang/bamboo_tracker_fr.ts -qm .qm/bamboo_tracker_fr.qm
/nix/store/qqa28hmysc23yy081d178jfd9a1yk8aw-bash-5.2-p15/bin/bash: line 1: /nix/store/axbwbk9697fzj4akqajbh1sw653c72yl-qtbase-6.4.2-dev/bin/lrelease: No such file or directory
make[1]: *** [Makefile:1358: .qm/bamboo_tracker_fr.qm] Error 127
```
The path it expects `lrelease` to be at is `<qt6.qtbase.dev>/bin/lrelease`, while it's actually at `<qt6.qttools.dev>/bin/lrelease`.

With Qt5, this works fine:
```
make[1]: Entering directory '/build/source/BambooTracker'
/nix/store/qyf983nr7l3mr8788486d1vv8w7y7qn5-qttools-5.15.8-dev/bin/lrelease lang/bamboo_tracker_fr.ts -qm .qm/bamboo_tracker_fr.qm
Updating '.qm/bamboo_tracker_fr.qm'...
```
### Steps To Reproduce
Steps to reproduce the behavior:

1. Find a package that should build on both Qt5 and Qt6 via qmake (See Additional context for an example)
2. `nix-build --no-out-link -E 'with import <nixpkgs> { }; libsForQt5.callPackage ./that-package.nix { }'` works
3. `nix-build --no-out-link -E 'with import <nixpkgs> { }; qt6Packages.callPackage ./that-package.nix { }'` fails

### Expected behavior
`qmake` knows where to find `lrelease`.

### Screenshots
n/a

### Additional context

  bambootracker, adjusted to build with Qt5 and Qt6:
```nix
{ stdenv
, lib
, fetchFromGitHub
, qmake
, pkg-config
, qttools
, qtbase
, qt5compat ? null
, rtaudio
, rtmidi
, wrapQtAppsHook
}:

assert (lib.versionAtLeast qtbase.version "6.0") -> qt5compat != null;

stdenv.mkDerivation rec {
  pname = "bambootracker";
  version = "0.6.1";

  src = fetchFromGitHub {
    owner = "BambooTracker";
    repo = "BambooTracker";
    rev = "v${version}";
    fetchSubmodules = true;
    sha256 = "sha256-Ymi1tjJCgStF0Rtseelq/YuTtBs2PrbF898TlbjyYUw=";
  };

  nativeBuildInputs = [
    pkg-config
    qmake
    qttools
    wrapQtAppsHook
  ];

  buildInputs = [
    qtbase
    rtaudio
    rtmidi
  ] ++ lib.optionals (lib.versionAtLeast qtbase.version "6.0") [
    qt5compat
  ];

  qmakeFlags = [ "CONFIG+=system_rtaudio" "CONFIG+=system_rtmidi" ];

  postConfigure = "make qmake_all";

  # Manually wrapping on Darwin
  dontWrapQtApps = stdenv.hostPlatform.isDarwin;

  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
    mkdir -p $out/Applications
    mv $out/{bin,Applications}/BambooTracker.app
    ln -s $out/{Applications/BambooTracker.app/Contents/MacOS,bin}/BambooTracker
    wrapQtApp $out/Applications/BambooTracker.app/Contents/MacOS/BambooTracker
  '';

  meta = with lib; {
    description = "A tracker for YM2608 (OPNA) which was used in NEC PC-8801/9801 series computers";
    homepage = "https://bambootracker.github.io/BambooTracker/";
    license = licenses.gpl2Plus;
    platforms = platforms.all;
    maintainers = with maintainers; [ OPNA2608 ];
    mainProgram = "BambooTracker";
  };
}

```
### Notify maintainers
@milahu
@NickCao

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89-xanmod1, NixOS, 22.11 (Raccoon), 22.11.2050.cc4bb87f545`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214765
