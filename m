From: "surr" <surr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to (cross-)compile wxMSW
Date: Wed, 12 Jun 2013 08:56:21 +0000
Message-ID: <612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/612
X-GitHub-Login: surr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c++ crosscompiler seems missing.

Steps to reproduce.
1. create cross.nix:
```
{ system ? builtins.currentSystem }:
        rec {
        target = {
            config = "i686-pc-mingw32";
            #config = "x86_64-w64-mingw32";
            arch = "x86";
            libc = "msvcrt";
            platform = null; # { name = "pc"; kernelMajor = "2.6"; };
        };
                nixpkgs = import <nixpkgs> {
            inherit system ;
            crossSystem = target;
            config = {
            };
        };
        }.nixpkgs
```
1. run
   `nix-store -r $(nix-instantiate -I ~/.nix-defexpr/channels/ cross.nix -A windows.wxMSW.crossDrv)`
2. fail with error message
```
building basedll_version_rc.o
 i686-pc-mingw32-windres -isrc/msw/version.rc -obasedll_version_rc.o    --define __WXMSW__         --define WXBUILDING --define WXDLLNAME=wxbase28u_gcc_custom --include-dir /tmp/nix-build-wxMSW-2.8.11-i686-pc-mingw32.drv-0/wxWidgets-2.8.11/lib/wx/include/i686-pc-mingw32-msw-unicode-release-2.8 --include-dir ./include --include-dir ./src/tiff --include-dir ./src/jpeg --include-dir ./src/png --include-dir ./src/zlib  --include-dir ./src/regex --include-dir ./src/expat/lib --define wxUSE_GUI=0 --define WXMAKINGDLL_BASE --define wxUSE_BASE=1
building basedll_appbase.o
 g++ -c -o basedll_appbase.o  -D__WXMSW__     -DWXBUILDING -I./src/tiff -I./src/jpeg -I./src/png -I./src/zlib  -I./src/regex -I./src/expat/lib -DwxUSE_GUI=0 -DWXMAKINGDLL_BASE -DwxUSE_BASE=1  -I/tmp/nix-build-wxMSW-2.8.11-i686-pc-mingw32.drv-0/wxWidgets-2.8.11/lib/wx/include/i686-pc-mingw32-msw-unicode-release-2.8 -I./include -mthreads -Wall -Wundef -Wno-ctor-dtor-privacy -O2 -fno-strict-aliasing ./src/common/appbase.cpp
cc1plus: error: unrecognized command line option '-mthreads'
make: *** [basedll_appbase.o] Error 1
```
1. Scroll up and ensure that c compiler is here but c++ compiler is absent:
```
checking for i686-pc-mingw32-gcc... i686-pc-mingw32-gcc
checking for C compiler default output file name... a.exe
checking whether the C compiler works... yes
checking whether we are cross compiling... yes
checking for suffix of executables... .exe
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether i686-pc-mingw32-gcc accepts -g... yes
checking for i686-pc-mingw32-gcc option to accept ANSI C... none needed
checking whether we are using the Intel C compiler... no
checking how to run the C preprocessor... i686-pc-mingw32-gcc -E
checking for egrep... grep -E
checking whether i686-pc-mingw32-gcc needs -traditional... no
checking for i686-pc-mingw32-g++... no
checking for i686-pc-mingw32-c++... no
checking for i686-pc-mingw32-gpp... no
checking for i686-pc-mingw32-aCC... no
checking for i686-pc-mingw32-CC... no
checking for i686-pc-mingw32-cxx... no
checking for i686-pc-mingw32-cc++... no
checking for i686-pc-mingw32-cl... no
checking for i686-pc-mingw32-FCC... no
checking for i686-pc-mingw32-KCC... no
checking for i686-pc-mingw32-RCC... no
checking for i686-pc-mingw32-xlC_r... no
checking for i686-pc-mingw32-xlC... no
checking for g++... g++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/612
