From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [CI] Update packages I maintain
Date: Thu, 21 Nov 2019 17:22:21 +0000
Message-ID: <73869.r321056001@nixpkgs.nixlore.dev>
In-Reply-To: <73869@nixpkgs.nixlore.dev>
References: <73869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73869#pullrequestreview-321056001
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a failure:

```
builder for '/nix/store/6adr4ipknp5yxv2ynx602vngxp9iz6yp-qgnomeplatform-0.6.0.drv' failed with exit code 2; last 10 log lines:
  substituteStream(): WARNING: pattern '$$[QT_INSTALL_PLUGINS]' doesn't match anything in file 'qgnomeplatform.pro'
  configuring
  QMAKEPATH=/nix/store/1j6sp2ljxl5m9731aghpydsn3cppvcpl-qtbase-5.12.5-dev:/nix/store/1j6sp2ljxl5m9731aghpydsn3cppvcpl-qtbase-5.12.5-dev:/nix/store/7b7cfyb6pa8bmlgjiwf5kflys8v5p0xw-qtwayland-5.12.5-dev:/nix/store/7b7cfyb6pa8bmlgjiwf5kflys8v5p0xw-qtwayland-5.12.5-dev:/nix/store/2494zw607f4l1qclvv4p5cvzx9rvwpz1-qtdeclarative-5.12.5-dev:/nix/store/2494zw607f4l1qclvv4p5cvzx9rvwpz1-qtdeclarative-5.12.5-dev:/nix/store/34dc2km0nxrsrxczbyfgmddz8ibbsdng-qtsvg-5.12.5-dev:/nix/store/34dc2km0nxrsrxczbyfgmddz8ibbsdng-qtsvg-5.12.5-dev
  qmake PREFIX=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_OUT=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_DEV=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_BIN=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_DOC=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0/share/doc/qt-5.12.5 NIX_OUTPUT_QML=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0/lib/qt-5.12.5/qml NIX_OUTPUT_PLUGIN=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0/lib/qt-5.12.5/plugins CONFIG+=release
  Info: creating stash file /build/source/.qmake.stash
  building
  build flags: -j24 -l24 SHELL=/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash
  cd common/ && ( test -e Makefile || /nix/store/1j6sp2ljxl5m9731aghpydsn3cppvcpl-qtbase-5.12.5-dev/bin/qmake -o Makefile /build/source/common/common.pro PREFIX=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_OUT=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_DEV=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_BIN=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0 NIX_OUTPUT_DOC=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0/share/doc/qt-5.12.5 NIX_OUTPUT_QML=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0/lib/qt-5.12.5/qml NIX_OUTPUT_PLUGIN=/nix/store/dq6lmdm2g20ajadab0lvpk0hlrc5cg77-qgnomeplatform-0.6.0/lib/qt-5.12.5/plugins CONFIG+=release ) && make -f Makefile
  Project ERROR: Unknown module(s) in QT: x11extras
  make: *** [Makefile:49: sub-common-make_first] Error 3
cannot build derivation '/nix/store/wij6939pgkdd1qvs192r39vqmgz8a4kg-env.drv': 1 dependencies couldn't be built
[19 built (1 failed), 158 copied (454.8 MiB), 83.9 MiB DL]
error: build of '/nix/store/wij6939pgkdd1qvs192r39vqmgz8a4kg-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73869
1 package failed to build:
qgnomeplatform
```
