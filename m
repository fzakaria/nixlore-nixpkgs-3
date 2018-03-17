From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_poppler:_0.56.0_=E2=86=92_0.62.0?=
Date: Sat, 17 Mar 2018 20:50:22 +0000
Message-ID: <34541.c373951591@nixpkgs.nixlore.dev>
In-Reply-To: <34541@nixpkgs.nixlore.dev>
References: <34541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34541#issuecomment-373951591
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch means `poppler` doesn't build for me on darwin. If I revert 1f6bdeaa97b14ec5b282182c9ff39bc7dc472e9e then it builds fine. 


```
build flags: -j1 -l1
[1/158] Building CXX object CMakeFiles/poppler.dir/goo/gfile.cc.o
[2/158] Building CXX object CMakeFiles/poppler.dir/goo/gmempp.cc.o
[3/158] Building CXX object CMakeFiles/poppler.dir/goo/GooHash.cc.o
FAILED: CMakeFiles/poppler.dir/goo/GooHash.cc.o 
/nix/store/dhbvzckljywvqls1wcq373dmr34nbpyj-clang-wrapper-5.0.1/bin/clang++  -DUSE_OPENJPEG2 -Dpoppler_EXPORTS -I../ -I../fofi -I../goo -I../poppler -I. -Ipoppler -I/nix/store/arsv0j30n86738r9svkfrhaj4n0ichl3-curl-7.58.0-dev/include -I/Library/Frameworks/Mono.framework/Headers -I/nix/store/fqh4n07a6s95b4j9g6zi2mnif5l6id9a-freetype-2.7.1-dev/include/freetype2 -I/nix/store/4g8dcp0ddp8ch2by42rbjrmn0pc3m6gd-zlib-1.2.11-dev/include -I/nix/store/ldc346z91bv4qkykzvlcva1iahdh3vfi-openjpeg-2.3.0-dev/include/openjpeg-2.3 -I/Library/Frameworks/UnixImageIO.framework/Headers -O3 -DNDEBUG -arch x86_64 -fPIC -MD -MT CMakeFiles/poppler.dir/goo/GooHash.cc.o -MF CMakeFiles/poppler.dir/goo/GooHash.cc.o.d -o CMakeFiles/poppler.dir/goo/GooHash.cc.o -c ../goo/GooHash.cc
../goo/GooHash.cc:358:12: error: use of undeclared identifier 'nullptr'
    return nullptr;
           ^
1 error generated.
ninja: build stopped: subcommand failed.
```
