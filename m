From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sun, 19 Apr 2020 12:21:26 +0000
Message-ID: <82694.c616120511@nixpkgs.nixlore.dev>
In-Reply-To: <82694@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#issuecomment-616120511
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux seems fine, but I'm still working on fixing this error on macOS Catalina:
```
runnable/extra-files/cpp11.cpp:2:10: fatal error: 'cstddef' file not found
#include <cstddef>
         ^~~~~~~~~
1 error generated.
failed to execute 'clang -m64 -c runnable/extra-files/cpp11.cpp -o test_results/runnable/cpp11.cpp.o -std=c++11'
make[1]: *** [Makefile:156: test_results/runnable/cpp11.d.out] Error 1
make[1]: *** Waiting for unfinished jobs....
 ... runnable/interface.d            -fPIC (-inline -release -g -O)
 ... runnable/ice10086b.d            -fPIC (-inline -release -g -O)
 ... runnable/test19639.d            -fPIC (-inline -release -g -O)
make: *** [Makefile:188: start_runnable_tests] Error 2
make: Leaving directory '/private/var/folders/d5/5ybzst6d2wbggcfhkjwl56s80000gn/T/nix-build-dmd-2.091.0.drv-0/dmd/test'
builder for '/nix/store/ikrcbkpxdwp3mx2cvbj65l1fv4cadslz-dmd-2.091.0.drv' failed with exit code 2
error: build of '/nix/store/ikrcbkpxdwp3mx2cvbj65l1fv4cadslz-dmd-2.091.0.drv' failed
```
Am thinking I need something like `MACOSX_DEPLOYMENT_TARGET=10.9` and/or `-std=libc++`
