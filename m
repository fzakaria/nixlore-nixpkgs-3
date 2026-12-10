From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 10 Dec 2026 16:42:49 +0000
Message-ID: <596488.c7593286011@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7593286011
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210164249._qfA-lUyVMzohjnbOJ-oX-fqSVUZ7WuUk2YaScY6J7M@z>

> I'm unable to build the package on my end if the CRT stuff is dropped.

LLVM 21 finished building. Using `llvmPackages_21.stdenv`, it failed to build.
```
FAILED: [code=1] Bin/libwow64fex.dll Source/Windows/WOW64/libwow64fex.dll.a
: && /nix/store/kavyq5aimysn7i2r4l5cdkn73sfp118h-aarch64-w64-mingw32-clang-wrapper-21.1.8/bin/aarch64-w64-mingw32-clang++ -O3 -DNDEBUG -fomit-frame-pointer  -shared -static -Wl,--file-alignment=4096,/mllvm:-align-loops=1 -static -nostdlib -no>
aarch64-w64-mingw32-ld: error: undefined symbol: __declspec(dllimport) _isxdigit_l
>>> referenced by libc++.a(locale.cpp.obj):(std::__1::__num_put<char>::__widen_and_group_float(char*, char*, char*, char*, char*&, char*&, std::__1::locale const&))
>>> referenced by libc++.a(locale.cpp.obj):(std::__1::__num_put<char>::__widen_and_group_float(char*, char*, char*, char*, char*&, char*&, std::__1::locale const&))
>>> referenced by libc++.a(locale.cpp.obj):(std::__1::__num_put<wchar_t>::__widen_and_group_float(char*, char*, char*, wchar_t*, wchar_t*&, wchar_t*&, std::__1::locale const&))
>>> referenced 1 more times

aarch64-w64-mingw32-ld: error: undefined symbol: __declspec(dllimport) _isdigit_l
>>> referenced by libc++.a(locale.cpp.obj):(std::__1::__num_put<char>::__widen_and_group_float(char*, char*, char*, char*, char*&, char*&, std::__1::locale const&))
>>> referenced by libc++.a(locale.cpp.obj):(std::__1::__num_put<char>::__widen_and_group_float(char*, char*, char*, char*, char*&, char*&, std::__1::locale const&))
>>> referenced by libc++.a(locale.cpp.obj):(std::__1::__num_put<wchar_t>::__widen_and_group_float(char*, char*, char*, wchar_t*, wchar_t*&, wchar_t*&, std::__1::locale const&))
>>> referenced 1 more times
```
Considering that there is also a known bug building with LLVM 21, I’d suggest using `llvmPackages_23.stdenv`. Once FEX-2701 is out, you can drop it in favor of the default `stdenv`, which will have LLVM 23 by then.
