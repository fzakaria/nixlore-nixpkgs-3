From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libui: adds missing pkg-config file and headers
Date: Fri, 22 Jul 2016 13:58:39 +0000
Message-ID: <17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17173
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In my previos PR #17005 I added the libui library. To test that the library not only was built successfully, but also that it was working, I used the test application that was shipped with the library.

However, the test application build uses a relative path for the shared library and the headers. So building and running the test program worked since it was built in the library's source tree.

But when you want to use the library as a nixpkg dependency the library dir will only contain the shared library `libui.so.0`:
``` bash
$ tree /nix/store/3bx887yqs7xkyfq29r1a27r9v94phy5r-libui-3.1.a
/nix/store/3bx887yqs7xkyfq29r1a27r9v94phy5r-libui-3.1.a
└── libui.so.0
```
Which means you can't include the headers and there's not a `pkg-config` entry to use, making this library unusable.

This PR adds a pkg-config file and copying of the header files. Which makes the result look like this:
``` bash
$ tree /nix/store/pcahv5nbjlw9llmvbsrbvzj3hq964vdc-libui-3.1a
/nix/store/pcahv5nbjlw9llmvbsrbvzj3hq964vdc-libui-3.1a
├── include
│   ├── ui.h
│   └── ui_unix.h
└── lib
    ├── libui.so -> /nix/store/pcahv5nbjlw9llmvbsrbvzj3hq964vdc-libui-3.1a/lib/libui.so.0
    ├── libui.so.0
    └── pkgconfig
        └── libui.pc
```
To see what files were needed I looked at [the projects issue 116](https://github.com/andlabs/libui/issues/116) and then I built the [controlgallery example](https://github.com/andlabs/libui/blob/6ebdc96b93273c3cedf81159e7843025caa83058/examples/controlgallery/main.c) as a separate nixpkg. I changed all relative header paths in the source file to `#include <ui.h>` and used the following Makefile:
``` make
TARGET = main

CFLAGS=-g -Wall -Wextra $(shell pkg-config --cflags libui)
LDFLAGS=$(shell pkg-config --libs libui)

all: $(TARGET)
```
And built it with the following `default.nix` file:
``` nix
{ stdenv, lib, makeWrapper, pkgconfig, libui }:

let
  shortName = "libui-test";
  version   = "1.0.0";
in
  stdenv.mkDerivation rec {
    name = "${shortName}-${version}";
    src  = ./src;

    buildInputs = [ makeWrapper pkgconfig libui ];

    installPhase = ''
      mkdir -p $out/bin

      cp main $out/bin/${shortName}

      wrapProgram $out/bin/${shortName} \
        --prefix LD_LIBRARY_PATH ":" "${lib.makeLibraryPath
            [ libui ]
          }"
    '';
  }
```
The resulting executable works and links against libui and gtk:
``` bash
$ ldd result/bin/.libui-test-wrapped | grep libui
        libui.so.0 => /nix/store/7mqskw0dxff96g8x6zg5rxyjvhbxmp65-libui-3.1a/lib/libui.so.0 (0x00007f7d827e8000)

$ ldd result/bin/.libui-test-wrapped | grep gtk
        libgtk-3.so.0 => /nix/store/faxfzshl9qw4677cy4v2yk1ah8g649kh-gtk+3-3.18.5/lib/libgtk-3.so.0 (0x00007feb43ed8000)
        libgdk-3.so.0 => /nix/store/faxfzshl9qw4677cy4v2yk1ah8g649kh-gtk+3-3.18.5/lib/libgdk-3.so.0 (0x00007feb43c18000)
```
Here's a screenshot of the program running:

![image](http://i.imgur.com/kcqPIXa.png)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17173
base-commit: 99bfa00bf6b3477850506517625497e837cdbbb5
