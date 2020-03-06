From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc2 -> rc3
Date: Fri, 06 Mar 2020 07:43:34 +0000
Message-ID: <81819.c595643639@nixpkgs.nixlore.dev>
In-Reply-To: <81819@nixpkgs.nixlore.dev>
References: <81819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81819#issuecomment-595643639
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local build on Darwin `nix-build -A llvmPackages_10` gives
```
Scanning dependencies of target clangTidyCppCoreGuidelinesModule
[ 93%] Built target clangTidyAbseilModule
[ 93%] Linking CXX static library ../../../../lib/libclangTidyCppCoreGuidelinesModule.a
[ 93%] Built target clangTidyFuchsiaModule
[ 93%] Built target clangTidyCppCoreGuidelinesModule
Scanning dependencies of target clangTidyBugproneModule
Undefined symbols for architecture x86_64:
  "getPollyPluginInfo()", referenced from:
[ 93%] Linking CXX static library ../../../../lib/libclangTidyBugproneModule.a
      (anonymous namespace)::EmitAssemblyHelper::EmitAssemblyWithNewPassManager(clang::BackendAction, std::__1::unique_ptr<llvm::raw_pwrite_stream, std::__1::default_delete<llvm::raw_pwrite_stream> >) in BackendUtil.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [tools/clang-shlib/CMakeFiles/clang-cpp.dir/build.make:1685: lib/libclang-cpp.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:10545: tools/clang-shlib/CMakeFiles/clang-cpp.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 93%] Built target clangTidyBugproneModule
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/qgaq87wflydxnzbs7r8x1l0dnw9bqz8y-clang-10.0.0rc3.drv' failed with exit code 2
error: build of '/nix/store/qgaq87wflydxnzbs7r8x1l0dnw9bqz8y-clang-10.0.0rc3.drv' failed
```
@DieGoldeneEnte maybe you can confirm this build error on Linux too? I am suspecting a linker bug.

Or maybe it's not a linker bug, as I see:
```
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    LINK_POLLY_INTO_TOOLS
    WITH_POLLY
```
Do we activate Polly the wrong way? Did the options change? Or is polly on by default now?

Relevant: http://prereleases.llvm.org/10.0.0/rc3/tools/polly/docs/ReleaseNotes.html
