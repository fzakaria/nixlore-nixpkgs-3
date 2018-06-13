From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iOS cross compilation is broken on libcxxabi
Date: Wed, 13 Jun 2018 00:31:31 +0000
Message-ID: <41906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41906
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running this command:

```
nix build -f . --arg crossSystem '(import ./lib).systems.examples.iphone64' --arg localSystem '{system = "x86_64-darwin"; }' llvmPackages.libcxxabi
```

Gives this error:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/jq8nv02z8cl9jiilrj1djhvf4s2vwn1l-libcxxabi-5.0.2.src.tar.xz
source root is libcxxabi-5.0.2.src
unpacking source archive /nix/store/sfzbcpldv7aqgbcam34mnxnfgnam8kc8-libcxx-5.0.2.src.tar.xz
unpacking source archive /nix/store/sa0aa2kbl06x4rnz58zwpk51y7bm4ag9-llvm-5.0.2.src.tar.xz
setting SOURCE_DATE_EPOCH to timestamp 1500473059 of file libcxxabi-5.0.2.src/CMakeLists.txt
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9sbc2rmzkfm29g75mz1hp241mlp8b53g-libc++abi-5.0.2-aarch64-apple-ios/include -DCMAKE_INSTALL_LIBDIR=/nix/store/9sbc2rmzkfm29g75mz1hp241mlp8b53g-libc++abi-5.0.2-aarch64-apple-ios/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/9sbc2rmzkfm29g75mz1hp241mlp8b53g-libc++abi-5.0.2-aarch64-apple-ios/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-strip -DCMAKE_RANLIB=/nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-ranlib -DCMAKE_AR=/nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-ar -DCMAKE_C_COMPILER=aarch64-apple-ios-clang -DCMAKE_CXX_COMPILER=aarch64-apple-ios-clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/9sbc2rmzkfm29g75mz1hp241mlp8b53g-libc++abi-5.0.2-aarch64-apple-ios -DLLVM_PATH=/private/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/llvm-5.0.2.src -DLIBCXXABI_LIBCXX_PATH=/private/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxx-5.0.2.src 
-- The CXX compiler identification is Clang 5.0.2
-- The C compiler identification is Clang 5.0.2
-- Check for working CXX compiler: /nix/store/ygmasrxw60z61nlx5dfak99a9z9abdmg-aarch64-apple-ios-clang-wrapper-5.0.2/bin/aarch64-apple-ios-clang++
-- Check for working CXX compiler: /nix/store/ygmasrxw60z61nlx5dfak99a9z9abdmg-aarch64-apple-ios-clang-wrapper-5.0.2/bin/aarch64-apple-ios-clang++ -- broken
CMake Error at /nix/store/z745hk4k2dzbv6dp2ydfpx7s4r6560cj-cmake-3.11.2/share/cmake-3.11/Modules/CMakeTestCXXCompiler.cmake:45 (message):
  The C++ compiler

    "/nix/store/ygmasrxw60z61nlx5dfak99a9z9abdmg-aarch64-apple-ios-clang-wrapper-5.0.2/bin/aarch64-apple-ios-clang++"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxxabi-5.0.2.src/build/CMakeFiles/CMakeTmp
    
    Run Build Command:"/nix/store/z5rqaswz79lxhqhgww160485zwxp5zhb-gnumake-4.2.1/bin/make" "cmTC_67e18/fast"
    /nix/store/z5rqaswz79lxhqhgww160485zwxp5zhb-gnumake-4.2.1/bin/make -f CMakeFiles/cmTC_67e18.dir/build.make CMakeFiles/cmTC_67e18.dir/build
    make[1]: Entering directory '/private/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxxabi-5.0.2.src/build/CMakeFiles/CMakeTmp'
    Building CXX object CMakeFiles/cmTC_67e18.dir/testCXXCompiler.cxx.o
    /nix/store/ygmasrxw60z61nlx5dfak99a9z9abdmg-aarch64-apple-ios-clang-wrapper-5.0.2/bin/aarch64-apple-ios-clang++    -arch x86_64   -o CMakeFiles/cmTC_67e18.dir/testCXXCompiler.cxx.o -c /tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxxabi-5.0.2.src/build/CMakeFiles/CMakeTmp/testCXXCompiler.cxx
    Linking CXX executable cmTC_67e18
    /nix/store/z745hk4k2dzbv6dp2ydfpx7s4r6560cj-cmake-3.11.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_67e18.dir/link.txt --verbose=1
    /nix/store/ygmasrxw60z61nlx5dfak99a9z9abdmg-aarch64-apple-ios-clang-wrapper-5.0.2/bin/aarch64-apple-ios-clang++    -arch x86_64 -Wl,-search_paths_first -Wl,-headerpad_max_install_names   CMakeFiles/cmTC_67e18.dir/testCXXCompiler.cxx.o  -o cmTC_67e18 
    fatal error: /nix/store/a1w8w04kr8b1glznwqyf4najcqz61pqa-aarch64-apple-ios-cctools-binutils-darwin/bin/aarch64-apple-ios-lipo: /private/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/-31d16b.out and /private/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/-038400.out have the same architectures (arm64) and can't be in the same fat output file
    clang-5.0: error: lipo command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_67e18.dir/build.make:87: cmTC_67e18] Error 1
    make[1]: Leaving directory '/private/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxxabi-5.0.2.src/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:126: cmTC_67e18/fast] Error 2
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:21 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxxabi-5.0.2.src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-libc++abi-5.0.2-aarch64-apple-ios.drv-2/libcxxabi-5.0.2.src/build/CMakeFiles/CMakeError.log".
```

We can't figure out why it's doing this. Maybe someone who knows more about Apple/LLVM has some ideas?

/cc @Ericson2314 @dtzWill @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41906
