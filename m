From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 14:51:12 +0000
Message-ID: <41499.c395096891@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395096891
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this! The Linux version builds and starts fine, on osx 10.13.5 I got the following:
```
make[3]: Entering directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
[100%] Linking CXX executable ../../bin/yaml2obj
cd /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/tools/yaml2obj && /nix/store/9nr9323rdvl9lbjkxz8lkahp1n8g69hn-cmake-3.11.2/bin/cmake -E cmake_link_script CMakeFiles/yaml2obj.dir/link.txt --verbose=y
/nix/store/2wc9z9plpwwmy1ck3g5wl34brcknvzp4-clang-wrapper-5.0.2/bin/clang++   -stdlib=libc++ -fPIC -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -std=c++11 -Wall -W -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -pedantic -Wno-long-long -Wcovered-switch-default -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wstring-conversion -O3 -DNDEBUG -arch x86_64 -Wl,-search_paths_first -Wl,-headerpad_max_install_names  -stdlib=libc++  -Wl,-dead_strip CMakeFiles/yaml2obj.dir/yaml2obj.cpp.o CMakeFiles/yaml2obj.dir/yaml2coff.cpp.o CMakeFiles/yaml2obj.dir/yaml2elf.cpp.o CMakeFiles/yaml2obj.dir/yaml2macho.cpp.o CMakeFiles/yaml2obj.dir/yaml2wasm.cpp.o  -o ../../bin/yaml2obj ../../lib/libLLVM.dylib
make[3]: Leaving directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
[100%] Built target yaml2obj
make -f CMakeFiles/check-all.dir/build.make CMakeFiles/check-all.dir/depend
make[3]: Entering directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
cd /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build && /nix/store/9nr9323rdvl9lbjkxz8lkahp1n8g69hn-cmake-3.11.2/bin/cmake -E cmake_depends "Unix Makefiles" /tmp/nix-build-llvm-6.0.0.drv-0/llvm /tmp/nix-build-llvm-6.0.0.drv-0/llvm /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/CMakeFiles/check-all.dir/DependInfo.cmake --color=
Dependee "/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/CMakeFiles/check-all.dir/DependInfo.cmake" is newer than depender "/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/CMakeFiles/check-all.dir/depend.internal".
Dependee "/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/CMakeFiles/CMakeDirectoryInformation.cmake" is newer than depender "/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/CMakeFiles/check-all.dir/depend.internal".
Scanning dependencies of target check-all
make[3]: Leaving directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
make -f CMakeFiles/check-all.dir/build.make CMakeFiles/check-all.dir/build
make[3]: Entering directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
[100%] Running all regression tests
/nix/store/q3ncxyf9ql0wffblk758a2790mjfvan6-python-2.7.15/bin/python2.7 /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/./bin/llvm-lit -sv /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/utils/lit /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/test
llvm-lit: /tmp/nix-build-llvm-6.0.0.drv-0/llvm/build/utils/lit/tests/lit.cfg:61: warning: Could not import psutil. Some tests will be skipped and the --timeout command line argument will not work.
llvm-lit: /tmp/nix-build-llvm-6.0.0.drv-0/llvm/utils/lit/lit/TestingConfig.py:101: fatal: unable to parse config file '/tmp/nix-build-llvm-6.0.0.drv-0/llvm/test/lit.cfg.py', traceback: Traceback (most recent call last):
  File "/tmp/nix-build-llvm-6.0.0.drv-0/llvm/utils/lit/lit/TestingConfig.py", line 88, in load_from_path
    exec(compile(data, path, 'exec'), cfg_globals, None)
  File "/tmp/nix-build-llvm-6.0.0.drv-0/llvm/test/lit.cfg.py", line 277, in <module>
    result = sysctl_cmd.stdout.read().decode('ascii')
NameError: name 'sysctl_cmd' is not defined

Could not exec sysctl
make[3]: *** [CMakeFiles/check-all.dir/build.make:58: CMakeFiles/check-all] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
make[2]: *** [CMakeFiles/Makefile2:291: CMakeFiles/check-all.dir/all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
make[1]: *** [CMakeFiles/Makefile2:298: CMakeFiles/check-all.dir/rule] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-llvm-6.0.0.drv-0/llvm/build'
make: *** [Makefile:251: check-all] Error 2
builder for '/nix/store/4qgf66paq2paidlrhxxjynxvhpy3pc4a-llvm-6.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/fj8vrq8w1inlr8a4i603ml2i34j3y710-julia-0.7.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fj8vrq8w1inlr8a4i603ml2i34j3y710-julia-0.7.0.drv' failed
```
If this is still expected please feel free to ping me once/if you need osx testers.
