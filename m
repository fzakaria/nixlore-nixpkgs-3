From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: type_traits not found
Date: Sat, 30 Jul 2022 04:30:18 +0000
Message-ID: <84552.c1200087155@nixpkgs.nixlore.dev>
In-Reply-To: <84552@nixpkgs.nixlore.dev>
References: <84552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84552#issuecomment-1200087155
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NIX_DEBUG=1 clang -xc++ -std=c++11 -stdlib=libc++ -nostdinc++ -I $(nix-build --no-out-link '<nixpkgs>' -A llvmPackages.libcxx)/include/c++/v1/ -I qtheaders/include/ -fsyntax-only qtheaders/include/QtWidgets/QPushButton -v`

Hi, I still got this error, when I tried to compile smokeqt from https://github.com/commonqt/commonqt5/,
this is my mkshell.nix https://github.com/prehonor/nixscript/blob/master/project/qt5env.nix

this is log :
[  0%] Generating smokedata.cpp, x_1.cpp, x_2.cpp, x_3.cpp, x_4.cpp, x_5.cpp, x_6.cpp, x_7.cpp, x_8.cpp, x_9.cpp, x_10.cpp, x_11.cpp, x_12.cpp, x_13.cpp, x_14.cpp, x_15.cpp, x_16.cpp, x_17.cpp, x_18.cpp, x_19.cpp, x_20.cpp
using generator "/home/prehonor/.local/bin/../lib/smokegen/generator_smoke.so"
didn't find file "/home/prehonor/CLionProjects/smokeqt/build/qtdefines"
parsing "/home/prehonor/CLionProjects/smokeqt/qtcore/qtcore_includes.h"
In file included from /home/prehonor/CLionProjects/smokeqt/qtcore/qtcore_includes.h:1:
In file included from /nix/store/q2s73wjkn5shgn2swp1gwibvzwipnlyi-qtbase-5.15.3-dev/include/QtCore/QtCore:4:
/nix/store/q2s73wjkn5shgn2swp1gwibvzwipnlyi-qtbase-5.15.3-dev/include/QtCore/qglobal.h:45:12: fatal error: 'type_traits' file not found
#  include <type_traits>
           ^~~~~~~~~~~~~
1 error generated.
make[2]: *** [qtcore/CMakeFiles/smokeqtcore.dir/build.make:75: qtcore/smokedata.cpp] Error 1
make[1]: *** [CMakeFiles/Makefile2:259: qtcore/CMakeFiles/smokeqtcore.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
