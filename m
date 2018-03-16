From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: fix build on Darwin
Date: Fri, 16 Mar 2018 09:02:48 +0000
Message-ID: <35667.c373647480@nixpkgs.nixlore.dev>
In-Reply-To: <35667@nixpkgs.nixlore.dev>
References: <35667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35667#issuecomment-373647480
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`poppler` 0.62 fails to build on darwin:

```
[3/114] Building CXX object CMakeFiles/poppler.dir/goo/GooHash.cc.o
FAILED: CMakeFiles/poppler.dir/goo/GooHash.cc.o
/nix/store/dhbvzckljywvqls1wcq373dmr34nbpyj-clang-wrapper-5.0.1/bin/clang++  -DUSE_OPENJPEG2 -Dpoppler_EXPORTS -I../ -I../fofi -I../goo -I../poppler -I. -Ipoppler -I/nix/store/yz2da4ynapy552wkkhim9vcnzs0p9kny-fontconfig-2.12.1-dev/include -I/nix/store/fqh4n07a6s95b4j9g6zi2mnif5l6id9a-freetype-2.7.1-dev/include/freetype2 -I/nix/store/4g8dcp0ddp8ch2by42rbjrmn0pc3m6gd-zlib-1.2.11-dev/include -I/Library/Frameworks/UnixImageIO.framework/Headers -I/nix/store/ldc346z91bv4qkykzvlcva1iahdh3vfi-openjpeg-2.3.0-dev/include/openjpeg-2.3 -O3 -DNDEBUG -arch x86_64 -fPIC -MD -MT CMakeFiles/poppler.dir/goo/GooHash.cc.o -MF CMakeFiles/poppler.dir/goo/GooHash.cc.o.d -o CMakeFiles/poppler.dir/goo/GooHash.cc.o -c ../goo/GooHash.cc
../goo/GooHash.cc:358:12: error: use of undeclared identifier 'nullptr'
    return nullptr;
```

I just confirmed locally that this patch fixes the build of `poppler_min` and `poppler` on darwin. Are there any reasons not to merge this?
