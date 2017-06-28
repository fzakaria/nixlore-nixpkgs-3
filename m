From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install rustBeta.rustc
Date: Wed, 28 Jun 2017 09:42:25 +0000
Message-ID: <26925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26925
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing rustBeta.rustc and Nightly fail, while stable is working.

### Steps to reproduce

When running
```bash
$ nix-env -iA nixos.rustBeta.rustc
```
I get the following errors:
```
installing ‘rustc-beta-2017-05-27’
these derivations will be built:
  /nix/store/8xqgw5zwcn4dc3961yqfh6ba2zs7gaqr-rustc-beta-2017-05-27.drv
building path(s) ‘/nix/store/a30haw9y4sxd35023xm0jpc377f83axb-rustc-beta-2017-05-27-doc’, ‘/nix/store/f4dsivgsf6sf9df1r0z9djvqmhwhgq32-rustc-beta-2017-05-27’
unpacking sources
unpacking source archive /nix/store/bh17236ir9rq7qjmbc8x7crz4yqrc21f-rustc-beta-src.tar.gz
source root is rustc-beta-src
setting SOURCE_DATE_EPOCH to timestamp 1495900800 of file rustc-beta-src/version
patching sources
applying patch /nix/store/ikhkzka7d1lrix85xzkqq44vrnfkhwgc-darwin-disable-fragile-tcp-tests.patch
patching file src/libstd/net/tcp.rs
Hunk #1 succeeded at 881 (offset 330 lines).
Hunk #2 succeeded at 1354 (offset 331 lines).
Hunk #3 succeeded at 1436 (offset 331 lines).
applying patch /nix/store/21pn42r95749rgmrzkkmfmhmnspjnw8y-grsec.patch
patching file src/test/run-make/relocation-model/Makefile
Hunk #1 succeeded at 2 with fuzz 1.
Hunk #2 succeeded at 17 with fuzz 2 (offset -1 lines).
removed 'src/test/run-make/linker-output-non-utf8/exec.rs'
removed 'src/test/run-make/linker-output-non-utf8/Makefile'
removed 'src/test/run-make/linker-output-non-utf8/library.rs'
removed directory 'src/test/run-make/linker-output-non-utf8'
removed 'src/test/run-pass/issue-36023.rs'
removed 'src/test/run-pass/issue-36474.rs'
configuring
fixing libtool script ./src/libbacktrace/ltmain.sh
configure flags: --prefix=/nix/store/f4dsivgsf6sf9df1r0z9djvqmhwhgq32-rustc-beta-2017-05-27 --release-channel=beta --enable-local-rust --local-rust-root=/nix/store/xkwzh9jh03sa2a2lnnd80hgrz4w2k6qk-rustc-bootstrap-1.16.0 --enable-rpath --enable-vendor --disable-locked-deps --enable-llvm-link-shared --default-linker=/nix/store/3k978nnp7ppjim34di40vwz5f95rsxhw-gcc-wrapper-5.4.0/bin/cc --default-ar=/nix/store/x9v0yxy5iybp2m2ccqwqkvxgjy7zrw8f-binutils-2.28/bin/ar --llvm-root=/nix/store/2dgvpablxrar9qcmdd02hciwr4alwkkw-llvm-3.9.1 --datadir=/nix/store/f4dsivgsf6sf9df1r0z9djvqmhwhgq32-rustc-beta-2017-05-27/share --infodir=/nix/store/f4dsivgsf6sf9df1r0z9djvqmhwhgq32-rustc-beta-2017-05-27/share/info
configure: looking for configure programs
configure: found program 'cmp'
configure: found program 'mkdir'
configure: found program 'printf'
configure: found program 'cut'
configure: found program 'head'
configure: found program 'grep'
configure: found program 'xargs'
configure: found program 'cp'
configure: found program 'find'
configure: found program 'uname'
configure: found program 'date'
configure: found program 'tr'
configure: found program 'sed'
configure: found program 'file'
configure: found program 'make'
configure: recreating config.tmp
configure: 
configure: processing ./configure args
configure: 
configure: CFG_ENABLE_LOCAL_RUST := 1 
configure: CFG_ENABLE_LLVM_LINK_SHARED := 1 
configure: CFG_ENABLE_VENDOR    := 1 
configure: CFG_LOCALSTATEDIR    := /var/lib 
configure: CFG_SYSCONFDIR       := /etc 
configure: CFG_DATADIR          := /nix/store/f4dsivgsf6sf9df1r0z9djvq ...
configure: CFG_INFODIR          := /nix/store/f4dsivgsf6sf9df1r0z9djvq ...
configure: CFG_LLVM_ROOT        := /nix/store/2dgvpablxrar9qcmdd02hciw ...
configure: CFG_PYTHON           :=  
configure: CFG_JEMALLOC_ROOT    :=  
configure: CFG_BUILD            :=  
configure: CFG_ANDROID_CROSS_PATH :=  
configure: CFG_I686_LINUX_ANDROID_NDK :=  
configure: CFG_ARM_LINUX_ANDROIDEABI_NDK :=  
configure: CFG_ARMV7_LINUX_ANDROIDEABI_NDK :=  
configure: CFG_AARCH64_LINUX_ANDROID_NDK :=  
configure: CFG_X86_64_LINUX_ANDROID_NDK :=  
configure: CFG_NACL_CROSS_PATH  :=  
configure: CFG_MUSL_ROOT        := /usr/local 
configure: CFG_MUSL_ROOT_X86_64 :=  
configure: CFG_MUSL_ROOT_I686   :=  
configure: CFG_MUSL_ROOT_ARM    :=  
configure: CFG_MUSL_ROOT_ARMHF  :=  
configure: CFG_MUSL_ROOT_ARMV7  :=  
configure: CFG_EXTRA_FILENAME   :=  
configure: CFG_QEMU_ARMHF_ROOTFS :=  
configure: CFG_GIT              := /nix/store/kk8136mz2jyx16prypz8h76m ...
configure: git: no git directory. Changing default release channel to stable
configure: CFG_RELEASE_CHANNEL  := beta 
configure: CFG_DEFAULT_LINKER   := /nix/store/3k978nnp7ppjim34di40vwz5 ...
configure: CFG_DEFAULT_AR       := /nix/store/x9v0yxy5iybp2m2ccqwqkvxg ...
configure: CFG_LIBDIR           := /nix/store/f4dsivgsf6sf9df1r0z9djvq ...
configure: 
configure: validating ./configure args
configure: 
configure: overriding settings for beta
configure: CFG_ENABLE_DEBUGINFO_LINES := 1 
configure: CFG_ENABLE_DEBUGINFO_ONLY_STD := 1 
configure: 
configure: looking for build programs
configure: 
configure: CFG_PYTHON           := /nix/store/x0hh2m7sgnhy0ynvqfyj5pqg ...
configure: CFG_DISABLE_VALGRIND_RPASS := 1 
configure: 
configure: using rustc at: /nix/store/xkwzh9jh03sa2a2lnnd80hgrz4w2k6qk-rustc-bootstrap-1.16.0 with version: rustc 1.16.0 (30cf806ef 2017-03-10)
configure: 
configure: CFG_LOCAL_RUST_ROOT  := /nix/store/xkwzh9jh03sa2a2lnnd80hgr ...
configure: CFG_CC               := gcc 
configure: CFG_CXX              := g++ 
configure: 
configure: writing configuration
configure: 
configure: CFG_SRC_DIR          := /tmp/nix-build-rustc-beta-2017-05-2 ...
configure: CFG_SRC_DIR_RELATIVE := ./ 
configure: CFG_BUILD_DIR        := /tmp/nix-build-rustc-beta-2017-05-2 ...
configure: CFG_OSTYPE           :=  
configure: CFG_CPUTYPE          :=  
configure: CFG_CONFIGURE_ARGS   := --prefix=/nix/store/f4dsivgsf6sf9df ...
configure: CFG_PREFIX           := /nix/store/f4dsivgsf6sf9df1r0z9djvq ...
configure: CFG_HOST             :=  
configure: CFG_TARGET           :=  
configure: CFG_LIBDIR_RELATIVE  := lib 
configure: CFG_DISABLE_MANAGE_SUBMODULES :=  
configure: CFG_AARCH64_LINUX_ANDROID_NDK :=  
configure: CFG_ARM_LINUX_ANDROIDEABI_NDK :=  
configure: CFG_ARMV7_LINUX_ANDROIDEABI_NDK :=  
configure: CFG_I686_LINUX_ANDROID_NDK :=  
configure: CFG_X86_64_LINUX_ANDROID_NDK :=  
configure: CFG_NACL_CROSS_PATH  :=  
configure: CFG_MANDIR           := /nix/store/f4dsivgsf6sf9df1r0z9djvq ...
configure: CFG_DOCDIR           := /nix/store/f4dsivgsf6sf9df1r0z9djvq ...
configure: CFG_USING_LIBCPP     :=  
configure: 
configure: cp -f /tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/bootstrap/mk/Makefile.in ./Makefile
configure: mv -f config.tmp config.mk
configure: 
configure: configured in release mode. for development consider --enable-debug
configure: 
configure: run `python ./x.py --help`
configure: 
building
make flags: SHELL=/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash    
   Compiling libc v0.2.21
   Compiling gcc v0.3.45
   Compiling getopts v0.2.14
   Compiling rustc-serialize v0.3.23
   Compiling filetime v0.1.10
   Compiling num_cpus v0.2.13
   Compiling build_helper v0.1.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/build_helper)
   Compiling cmake v0.1.22
   Compiling toml v0.1.30
   Compiling bootstrap v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/bootstrap)
    Finished dev [unoptimized] target(s) in 8.91 secs
Building stage0 std artifacts (x86_64-unknown-linux-gnu -> x86_64-unknown-linux-gnu)
   Compiling unwind v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/libunwind)
   Compiling gcc v0.3.45
   Compiling libc v0.2.21
   Compiling core v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/libcore)
   Compiling libc v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/rustc/libc_shim)
error: expected identifier, found keyword `type`
   --> src/libcore/num/dec2flt/rawfp.rs:135:7
    |
135 |     ($type: ident) => {
    |       ^^^^

error: expected identifier, found keyword `type`
   --> src/libcore/num/dec2flt/rawfp.rs:145:41
    |
145 |         const INFINITY: Self = $crate::$type::INFINITY;
    |                                         ^^^^

error: expected identifier, found keyword `type`
   --> src/libcore/num/dec2flt/rawfp.rs:146:36
    |
146 |         const NAN: Self = $crate::$type::NAN;
    |                                    ^^^^

   Compiling filetime v0.1.10
   Compiling build_helper v0.1.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/build_helper)
   Compiling std v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/libstd)
   Compiling compiler_builtins v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/libcompiler_builtins)
   Compiling cmake v0.1.22
   Compiling alloc_jemalloc v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/liballoc_jemalloc)
   Compiling rustc_msan v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/librustc_msan)
   Compiling rustc_lsan v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/librustc_lsan)
   Compiling rustc_tsan v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/librustc_tsan)
   Compiling rustc_asan v0.0.0 (file:///tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/librustc_asan)
error: aborting due to 3 previous errors

error: Could not compile `core`.
Build failed, waiting for other jobs to finish...
error: build failed


command did not execute successfully: "/nix/store/xkwzh9jh03sa2a2lnnd80hgrz4w2k6qk-rustc-bootstrap-1.16.0/bin/cargo" "build" "-j" "16" "--target" "x86_64-unknown-linux-gnu" "--release" "--frozen" "--features" "panic-unwind jemalloc backtrace" "--manifest-path" "/tmp/nix-build-rustc-beta-2017-05-27.drv-0/rustc-beta-src/src/libstd/Cargo.toml"
expected success, got: exit code: 101


Build completed unsuccessfully in 0:00:22
make: *** [Makefile:24: all] Error 1
builder for ‘/nix/store/8xqgw5zwcn4dc3961yqfh6ba2zs7gaqr-rustc-beta-2017-05-27.drv’ failed with exit code 2
error: build of ‘/nix/store/8xqgw5zwcn4dc3961yqfh6ba2zs7gaqr-rustc-beta-2017-05-27.drv’ failed
```
## Technical details

* System: nixos on unstable channel
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26925
