From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch default llvm to 3.5
Date: Wed, 04 Feb 2015 13:58:12 +0000
Message-ID: <6133.c72857961@nixpkgs.nixlore.dev>
In-Reply-To: <6133@nixpkgs.nixlore.dev>
References: <6133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6133#issuecomment-72857961
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, llvm35 itself fails to build for me. I tried current master 038a837 + this PR on x86_64-linux (chrooted nixos).

```
Building CXX object
  CMakeFiles/cmTryCompileExec1439295879.dir/testCXXCompiler.cxx.o


  /nix/store/vyasynvcp9jpgbysifya5b4cjknqllb2-gcc-wrapper-4.8.4/bin/g++
  -stdlib=libc++ -o
  CMakeFiles/cmTryCompileExec1439295879.dir/testCXXCompiler.cxx.o -c
  /tmp/nix-build-llvm-3.5.0.drv-0/llvm/build/CMakeFiles/CMakeTmp/testCXXCompiler.cxx


  g++: error: unrecognized command line option '-stdlib=libc++'

  make[1]: ***
  [CMakeFiles/cmTryCompileExec1439295879.dir/testCXXCompiler.cxx.o] Error 1

  make[1]: Leaving directory
  `/tmp/nix-build-llvm-3.5.0.drv-0/llvm/build/CMakeFiles/CMakeTmp'

  make: *** [cmTryCompileExec1439295879/fast] Error 2
```
