From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: fix build
Date: Thu, 18 Aug 2016 00:01:38 +0000
Message-ID: <17809.c240586088@nixpkgs.nixlore.dev>
In-Reply-To: <17809@nixpkgs.nixlore.dev>
References: <17809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17809#issuecomment-240586088
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build has failed on OS X, but it has never passed before.

I've looked through the logs carefuly and noticed the wrong C++ compiler is used.

```
CMake Error at /nix/store/z9sf7kj1r3cj8pln31c6km3fc9g0dxmg-cmake-3.6.0/share/cmake-3.6/Modules/CMakeTestCXXCompiler.cmake:54 (message):
  The C++ compiler
  "/nix/store/f7l4pskmpnx57az1maz9v6ax38nb597j-clang-3.7.1/bin/clang++" is
  not able to compile a simple test program.
...
  /nix/store/f7l4pskmpnx57az1maz9v6ax38nb597j-clang-3.7.1/bin/clang++ -arch
  x86_64 -Wl,-search_paths_first -Wl,-headerpad_max_install_names
  CMakeFiles/cmTC_0e23b.dir/testCXXCompiler.cxx.o -o cmTC_0e23b
  ld: library not found for -lstdc++
  clang-3.7: error: linker command failed with exit code 1 (use -v to see
  invocation)
```

Unwrapped clang is used instead of wrapped one. Pushing the fix...
