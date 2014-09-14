From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Sun, 14 Sep 2014 15:24:54 +0000
Message-ID: <3661.c55528964@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-55528964
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I disable `doCheck` in `libsigsegv`, the build proceeds further but fails:

```
$ git log -1 --format=oneline
25b395bc8d8b1590723dc42edd97561611f8db68 stop copying everything into the store
$ NIX_PATH=nixpkgs=. nix-shell -p stdenv

...

  /nix/store/a20x5r43agrfafdcbwyzm3wz632xfl5c-gcc-native/bin/c++ -std=c++11
  -o CMakeFiles/cmTryCompileExec2918878010.dir/testCXXCompiler.cxx.o -c
  /private/var/folders/1g/yfm550_10sb76p0z469bq9mr5zsthm/T/nix-build-llvm-3.4.2.drv-0/llvm/build/CMakeFiles/CMakeTmp/testCXXCompiler.cxx


  cc1plus: error: unrecognized command line option "-std=c++11"

  make[1]: ***
  [CMakeFiles/cmTryCompileExec2918878010.dir/testCXXCompiler.cxx.o] Error 1

  make: *** [cmTryCompileExec2918878010/fast] Error 2





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/1g/yfm550_10sb76p0z469bq9mr5zsthm/T/nix-build-llvm-3.4.2.drv-0/llvm/build/CMakeFiles/CMakeOutput.log".
See also "/private/var/folders/1g/yfm550_10sb76p0z469bq9mr5zsthm/T/nix-build-llvm-3.4.2.drv-0/llvm/build/CMakeFiles/CMakeError.log".
builder for ‘/nix/store/kl18lf62bvsk3sjsmm9j7sq3l3wsblmr-llvm-3.4.2.drv’ failed with exit code 1
```
