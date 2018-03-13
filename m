From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 12:22:45 +0000
Message-ID: <36902.c372647021@nixpkgs.nixlore.dev>
In-Reply-To: <36902@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#issuecomment-372647021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36902&attempt_id=e4e80a64-efbc-44a7-b9c8-9bdea153eaa6)

Attempted: grass, qgis

Partial log (click to expand)
```
/tmp/nix-build-qgis-2.18.16.drv-0/qgis-2.18.16/src/gui/../core/qgis.h:507:32: warning: extra ';' [-Wpedantic]
   _Pragma("GCC diagnostic pop");
                                ^
/tmp/nix-build-qgis-2.18.16.drv-0/qgis-2.18.16/src/gui/../core/qgsexpression.h:1602:1: note: in expansion of macro 'Q_NOWARN_DEPRECATED_POP'
 Q_NOWARN_DEPRECATED_POP
 ^~~~~~~~~~~~~~~~~~~~~~~
[ 42%] Building CXX object src/gui/CMakeFiles/qgis_gui.dir/moc_qgsowssourceselect.cxx.o
[ 42%] Building CXX object src/gui/CMakeFiles/qgis_gui.dir/moc_qgssourceselectdialog.cxx.o
building of ‘/nix/store/3vbhhzwg370dcg9vgv11i3mlhribyncg-qgis-2.18.16.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/3vbhhzwg370dcg9vgv11i3mlhribyncg-qgis-2.18.16.drv’ failed
```
