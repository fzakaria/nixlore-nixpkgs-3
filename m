From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Mon, 05 Aug 2019 21:04:37 +0000
Message-ID: <65221.rc310791555@nixpkgs.nixlore.dev>
In-Reply-To: <65221.rc310394295@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.rc310394295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310791555
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14594,6 +14594,13 @@ in
>      boost = boost159;
>    };
>  
> +  mysql80 = callPackage ../servers/sql/mysql/8.0.x.nix {
> +    inherit (darwin) cctools developer_cmds;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +    boost = boost169;
> +    stdenv = pkgs.clangStdenv;

Re: `stdenv` - This was one of the hardest things for me to work out (in no small part b/c I'm inexperienced with this - but I think there's also something wonky going on.)

If one simply changes to use the default `stdenv`, then the build still works on Darwin, but it fails on Linux with:
```
[  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/uvector.cpp.o
[  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/uvectr32.cpp.o
[  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/uvectr64.cpp.o
[  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/wintz.cpp.o
[  7%] Linking CXX static library libicuuc.a
[  7%] Built target icuuc
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/aj50pkqzx2z8z48jbz68f2pwp9xkvnyy-mysql-8.0.16.drv' failed with exit code 2
error: build of '/nix/store/aj50pkqzx2z8z48jbz68f2pwp9xkvnyy-mysql-8.0.16.drv' failed
```
A few data-points/factoids;

- As a general pro-forma thing, I just tried rebasing to use current `nixpkgs@master` (in case stdenv might be diff now), and it still had the same problem.
- When first working on this PR, I wound up trying several flavors of `stdenv` under Darwin+Linux. (`mysql` is a large package, so that took...  patience 😉 ) Setting it to `clangStdenv` was the only thing that worked on both. However, I didn't go in planning/expecting to explore those permutations, so I don't have very systemic notes.
- When first working on the patch, there were a few times where I tried running build commands by hand and used `make -j2` or `make -j3` to speed it up. This manifested new errors - and eventually I realized that going parallel was making it harder to build.   Feels like there may be a sequencing issue in the build system.
- The statement `enableParallelBuilding=true` was copied over from `5.7.x.nix`; I didn't register that it might be relevant until @aanderse pointed to its existence.
- I took a shot in the dark and tried permuting `stdenv=...,enableParallelBuilding=...` within a Linux system. On `clangStdenv`, the value of `enableParallelBuilding` doesn't seem to have much effect. On the default `stdenv`, it changes the outcome (*although both are failures*). Compare:

    * `Linux, stdenv=clangStdenv, enableParallelBuilding=true`: *Seems to build OK. (Haven't done a new/full run, but the first 10+ min of building seem fine.)*
    * `Linux, stdenv=clangStdenv, enableParallelBuilding=false`: *Seems to build OK. (Haven't done a new/full run, but the first 10+ min of building seem fine.)*
    * `Linux, stdenv=stdenv, enableParallelBuilding=true`: *Fails fairly quickly, with:*

        ```
        [  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/uvector.cpp.o
        [  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/uvectr32.cpp.o
        [  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/uvectr64.cpp.o
        [  7%] Building CXX object extra/icu/source/common/CMakeFiles/icuuc.dir/wintz.cpp.o
        [  7%] Linking CXX static library libicuuc.a
        [  7%] Built target icuuc
        make: *** [Makefile:152: all] Error 2
        builder for '/nix/store/aj50pkqzx2z8z48jbz68f2pwp9xkvnyy-mysql-8.0.16.drv' failed with exit code 2
        error: build of '/nix/store/aj50pkqzx2z8z48jbz68f2pwp9xkvnyy-mysql-8.0.16.drv' failed
        ```
    * `Linux, stdenv=stdenv, enableParallelBuilding=false`: Fails fairly quickly, with:

        ```
        > extern "C" struct rpl_transaction_ctx_service_st {
        >   int (*set_transaction_ctx)(
        >       Transaction_termination_ctx transaction_termination_ctx);
        > } * rpl_transaction_ctx_service;
        > int set_transaction_ctx(
        >     Transaction_termination_ctx transaction_termination_ctx);
        > #include <mysql/service_rpl_transaction_write_set.h>
        > struct Transaction_write_set {
        >   unsigned int m_flags;
        >   unsigned long write_set_size;
        >   unsigned long long *write_set;
        > };
        > extern "C" struct transaction_write_set_service_st {
        >   Transaction_write_set *(*get_transaction_write_set)(
        >       unsigned long m_thread_id);
        > } * transaction_write_set_service;
        > Transaction_write_set *get_transaction_write_set(unsigned long m_thread_id);
        > #include <mysql/service_rules_table.h>
        > #include <string>
        CMake Error at /tmp/nix-build-mysql-8.0.16.drv-0/mysql-8.0.16/cmake/do_abi_check.cmake:86 (MESSAGE):
          ABI check found difference between
          /tmp/nix-build-mysql-8.0.16.drv-0/mysql-8.0.16/include/mysql/services.h.pp
          and /tmp/nix-build-mysql-8.0.16.drv-0/mysql-8.0.16/build/abi_check.out


        make[2]: *** [CMakeFiles/abi_check.dir/build.make:57: CMakeFiles/abi_check] Error 1
        make[1]: *** [CMakeFiles/Makefile2:105: CMakeFiles/abi_check.dir/all] Error 2
        make: *** [Makefile:152: all] Error 2
        builder for '/nix/store/r9gx8an5v5wg5fgja9f7s2mx75zpyhv0-mysql-8.0.16.drv' failed with exit code 2
        error: build of '/nix/store/r9gx8an5v5wg5fgja9f7s2mx75zpyhv0-mysql-8.0.16.drv' failed
        ```
