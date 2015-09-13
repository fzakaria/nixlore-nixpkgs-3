From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 3.7
Date: Sun, 13 Sep 2015 23:09:51 +0000
Message-ID: <9815.c139927515@nixpkgs.nixlore.dev>
In-Reply-To: <9815@nixpkgs.nixlore.dev>
References: <9815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9815#issuecomment-139927515
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on OS X 10.11 GM and Xcode 7 GM.

<pre>
Scanning dependencies of target cxxabi_shared
[ 94%] Linking CXX shared library ../lib/libc++abi.dylib
[ 94%] Built target cxxabi_shared
Scanning dependencies of target cxxabi_static
[100%] Linking CXX static library ../lib/libc++abi.a
/nix/store/9g7c4vsqfcmvvlng8vpfmh9myaygxgk6-CLTools_Executables/Library/Developer/CommandLineTools/usr/bin/ranlib: file: ../lib/libc++abi.a(cxa_unexpected.cpp.o) has no symbols
/nix/store/9g7c4vsqfcmvvlng8vpfmh9myaygxgk6-CLTools_Executables/Library/Developer/CommandLineTools/usr/bin/ranlib: file: ../lib/libc++abi.a(cxa_unexpected.cpp.o) has no symbols
[100%] Built target cxxabi_static
installing
error: install_name_tool: input file: lib/libc++abi.a is not a Mach-O file
builder for ‘/nix/store/3cp3qd5lf5n0qbqprim84nny2fzca9i1-libc++abi-3.7.0.drv’ failed with exit code 1
</pre>

I had the same problem with my own fork. Anyway, I'm working on it.
