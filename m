From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scribusUnstable fails to install on nixos-unstable
Date: Mon, 14 Jan 2019 13:50:12 +0000
Message-ID: <53943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53943
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`scribusUnstable` fails to install on `nixos-unstable`. It worked before the recent update. It fails late on in the build phase.
```
[ 89%] Generating ui_pdfimportoptions.h
[ 89%] Generating moc_importpdf.cpp
[ 89%] Generating moc_importpdfplugin.cpp
[ 89%] Generating moc_pdfimportoptions.cpp
Scanning dependencies of target importpdf
[ 89%] Building CXX object scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/importpdf.cpp.o
In file included from /build/Scribus-r22730/scribus/plugins/import/pdf/importpdf.cpp:18:0:
/build/Scribus-r22730/scribus/plugins/import/pdf/slaoutput.h:31:10: fatal error: poppler/goo/gtypes.h: No such file or directory
 #include <poppler/goo/gtypes.h>
          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/build.make:78: scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/importpdf.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1763: scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 89%] Linking CXX shared module libimportpages.so
[ 89%] Linking CXX shared module libimportpct.so
[ 89%] Built target importpages
[ 89%] Built target importpct
[ 89%] Linking CXX shared module libimportodg.so
[ 89%] Built target importodg
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/zjlpzcxymksw4l5p1kqdi9n9ycc3pz9r-scribus-unstable-2018-10-13.drv' failed with exit code 2
```
### Steps to reproduce

Try to install `scribusUnstable` on `nixos-unstable`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03.git.626233e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166308.626233eee6e"`
 - nixpkgs: `/pkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53943
