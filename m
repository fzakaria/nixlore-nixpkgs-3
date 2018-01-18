From: "aKriJcz" <aKriJcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireshark 2.4.4 build broken
Date: Thu, 18 Jan 2018 11:20:59 +0000
Message-ID: <34003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34003
X-GitHub-Login: aKriJcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Package wireshark-gtk is broken after update to version 2.4.4.

Brief output with warnings:
```
...
CMake Warning at CMakeLists.txt:444 (find_package):
  By not providing "FindQt5Core.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt5Core", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt5Core" with any
  of the following names:

    Qt5CoreConfig.cmake
    qt5core-config.cmake

  Add the installation prefix of "Qt5Core" to CMAKE_PREFIX_PATH or set
  "Qt5Core_DIR" to a directory containing one of the above files.  If
  "Qt5Core" provides a separate development package or SDK, be sure it has
  been installed.

...

CMake Error at CMakeLists.txt:947 (find_package):
  By not providing "FindQt5Core.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt5Core", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt5Core" with any
  of the following names:

    Qt5CoreConfig.cmake
    qt5core-config.cmake

  Add the installation prefix of "Qt5Core" to CMAKE_PREFIX_PATH or set
  "Qt5Core_DIR" to a directory containing one of the above files.  If
  "Qt5Core" provides a separate development package or SDK, be sure it has
  been installed.


-- Configuring incomplete, errors occurred!
...
```

### Steps to reproduce

Updated system (nixos-rebuild switch --upgrade) with wireshark-gtk in installed packages.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.76, NixOS, 17.09.2731.92d088e891e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2799.d9a2891c32e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

## Temporary fix
I had to revert to previous version 2.4.2 with configuration override:
```
wireshark-gtk = super.wireshark-gtk.overrideAttrs (oldAttrs: let
  version = "2.4.2";
in rec {
  name = "wireshark-gtk-${version}";
  src = super.fetchurl {
    url = "http://www.wireshark.org/download/src/all-versions/wireshark-${version}.tar.xz";
    sha256 = "0zglapd3sz08p2z9x8a5va3jnz17b3n5a1bskf7f2dgx6m3v5b6i";
  };
});
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34003
