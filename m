From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim fails to build on aarch64
Date: Tue, 14 Aug 2018 12:52:09 +0000
Message-ID: <45026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45026
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `neovim` package fails to build on aarch64 on nixos-unstable channel.


### Steps to reproduce

```
$> nix-shell -p neovim
these derivations will be built:
  /nix/store/vchimknrwxaf46k3w4vnvai6cq783q0b-neovim-unwrapped-0.3.1.drv
  /nix/store/1js0550xmkjy4lx7di4bilzbh1wm3ayc-neovim-0.3.1.drv
building '/nix/store/vchimknrwxaf46k3w4vnvai6cq783q0b-neovim-unwrapped-0.3.1.drv'...
unpacking sources
unpacking source archive /nix/store/zg7vi1k141fkhimmbqs2l0z5zymx1gsq-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zvpdp8x4hd3shsprm540ffaqq62j0zl9-neovim-unwrapped-0.3.1/include -DCMAKE_INSTALL_LIBDIR=/nix/store/zvpdp8x4hd3shsprm540ffaqq62j0zl9-neovim-unwrapped-0.3.1/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/zvpdp8x4hd3shsprm54
0ffaqq62j0zl9-neovim-unwrapped-0.3.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip -DCMAKE_RANLIB=/nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/ranl
ib -DCMAKE_AR=/nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zvpdp8x4hd3shsprm540ffaqq62j0zl9-neovim-unwrapped-0.3.1 -DLUA_PRG=/nix/store/5lwpysvm05n25prj969f7znx8mzja84y-luajit-2.1.0-beta3/bin/lua -DGPERF_PRG=/nix/stor
e/g36cd9jmq8rk65n7hfz076knh1k1gj9q-gperf-3.1/bin/gperf
-- The C compiler identification is GNU 7.3.0
-- Check for working C compiler: /nix/store/r4yzs2pnn47k9f1m6l69r9p5nlv2figm-gcc-wrapper-7.3.0/bin/gcc
-- Check for working C compiler: /nix/store/r4yzs2pnn47k9f1m6l69r9p5nlv2figm-gcc-wrapper-7.3.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Replacing -O3 in CMAKE_C_FLAGS_RELEASE with -O2.
-- Performing Test HAS_OG_FLAG
-- Performing Test HAS_OG_FLAG - Success
-- Performing Test HAS_ACCEPTABLE_FORTIFY
-- Performing Test HAS_ACCEPTABLE_FORTIFY - Success
-- Performing Test HAVE_EXECINFO_BACKTRACE
-- Performing Test HAVE_EXECINFO_BACKTRACE - Success
-- Performing Test HAS_WIMPLICIT_FALLTHROUGH_FLAG
-- Performing Test HAS_WIMPLICIT_FALLTHROUGH_FLAG - Success
-- Performing Test HAS_WVLA_FLAG
-- Performing Test HAS_WVLA_FLAG - Success
-- Performing Test HAS_FSTACK_PROTECTOR_STRONG_FLAG
-- Performing Test HAS_FSTACK_PROTECTOR_STRONG_FLAG - Success
-- Performing Test HAS_FSTACK_PROTECTOR_FLAG
-- Performing Test HAS_FSTACK_PROTECTOR_FLAG - Success
-- Performing Test HAS_DIAG_COLOR_FLAG
-- Performing Test HAS_DIAG_COLOR_FLAG - Success
-- Performing Test HAS_NO_ARRAY_BOUNDS_FLAG
-- Performing Test HAS_NO_ARRAY_BOUNDS_FLAG - Success
-- Found PkgConfig: /nix/store/091bir0r4wdbq898i8v6z33297mx69k1-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for kstat_lookup in kstat
-- Looking for kstat_lookup in kstat - not found
-- Looking for kvm_open in kvm
-- Looking for kvm_open in kvm - not found
-- Looking for gethostbyname in nsl
-- Looking for gethostbyname in nsl - found
-- Looking for perfstat_cpu in perfstat
-- Looking for perfstat_cpu in perfstat - not found
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Looking for sendfile in sendfile
-- Looking for sendfile in sendfile - not found
-- Found LibUV: /nix/store/6w56ng8h00cyvqhjavwj1q1c1r9aqash-libuv-1.21.0/lib/libuv.so
-- Found Msgpack: /nix/store/msmdanlnkx7mxixjjrz2msgakmzblqb8-libmsgpack-2.1.5/lib/libmsgpackc.so (found suitable version "2.1.5", minimum required is "1.0.0")
-- Found LuaJit: /nix/store/5lwpysvm05n25prj969f7znx8mzja84y-luajit-2.1.0-beta3/lib/libluajit-5.1.so
-- Performing Test MSGPACK_HAS_FLOAT32
-- Performing Test MSGPACK_HAS_FLOAT32 - Success
-- Found unibilium: /nix/store/8rbvs43rl6pm48czf1c83a6waw1l49nz-unibilium-2.0.0/lib/libunibilium.so
-- Performing Test UNIBI_HAS_VAR_FROM
-- Performing Test UNIBI_HAS_VAR_FROM - Success
-- Found LibTermkey: /nix/store/jdy810mlm201kpz551i6yg91xy310qs0-libtermkey-0.20/lib/libtermkey.so
-- Found LibVterm: /nix/store/3ngiykhzcqgr7y5xc9kj9lcbq10591j3-neovim-libvterm-2017-11-05/lib/libvterm.so
-- Found JeMalloc: /nix/store/nw0486337wn6mdig0pmganl23bqy2c3j-jemalloc-5.0.1/lib/libjemalloc.so
-- Performing Test HAVE_WORKING_LIBINTL
-- Performing Test HAVE_WORKING_LIBINTL - Success
-- Looking for _nl_msg_cat_cntr
-- Looking for _nl_msg_cat_cntr - found
-- Found Iconv
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Checking Lua interpreter /nix/store/5lwpysvm05n25prj969f7znx8mzja84y-luajit-2.1.0-beta3/bin/lua
-- Using the Lua interpreter /nix/store/5lwpysvm05n25prj969f7znx8mzja84y-luajit-2.1.0-beta3/bin/lua.
-- MIN_LOG_LEVEL not specified
-- Performing Test HAS_WNO_STATIC_IN_INLINE_FLAG
-- Performing Test HAS_WNO_STATIC_IN_INLINE_FLAG - Success
-- Found Gettext: /nix/store/4wiy073gn2i8ipdnii4s3xzh34hcpz83-gettext-0.19.8.1/bin/msgmerge (found version "0.19.8.1")
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of int
-- Check size of int - done
-- Check size of long
-- Check size of long - done
-- Check size of intmax_t
-- Check size of intmax_t - done
-- Check size of size_t
-- Check size of size_t - done
-- Check size of long long
-- Check size of long long - done
-- Check size of void *
-- Check size of void * - done
-- Looking for _NSGetEnviron
-- Looking for _NSGetEnviron - not found
-- Looking for include file iconv.h
-- Looking for include file iconv.h - found
-- Looking for include file langinfo.h
-- Looking for include file langinfo.h - found
-- Looking for include file locale.h
-- Looking for include file locale.h - found
-- Looking for include file pwd.h
-- Looking for include file pwd.h - found
-- Looking for include file strings.h
-- Looking for include file strings.h - found
-- Looking for include file sys/wait.h
-- Looking for include file sys/wait.h - found
-- Looking for include file sys/utsname.h
-- Looking for include file sys/utsname.h - found
-- Looking for include file termios.h
-- Looking for include file termios.h - found
-- Looking for include file utime.h
-- Looking for include file utime.h - found
-- Looking for include file sys/uio.h
-- Looking for include file sys/uio.h - found
-- Looking for fseeko
-- Looking for fseeko - found
-- Looking for getpwent
-- Looking for getpwent - found
-- Looking for getpwnam
-- Looking for getpwnam - found
-- Looking for getpwuid
-- Looking for getpwuid - found
-- Looking for uv_translate_sys_error
-- Looking for uv_translate_sys_error - not found
-- Looking for readv
-- Looking for readv - found
-- Looking for _putenv_s
-- Looking for _putenv_s - not found
-- Looking for opendir
-- Looking for opendir - found
-- Looking for readlink
-- Looking for readlink - found
-- Looking for setenv
-- Looking for setenv - found
-- Looking for unsetenv
-- Looking for unsetenv - found
-- Looking for setpgid
-- Looking for setpgid - found
-- Looking for setsid
-- Looking for setsid - found
-- Looking for sigaction
-- Looking for sigaction - found
-- Looking for strcasecmp
-- Looking for strcasecmp - found
-- Looking for strncasecmp
-- Looking for strncasecmp - found
-- Looking for utime
-- Looking for utime - found
-- Looking for utimes
-- Looking for utimes - found
-- Looking for FD_CLOEXEC
-- Looking for FD_CLOEXEC - found
-- Looking for CODESET
-- Looking for CODESET - found
-- Looking for include file endian.h
-- Looking for include file endian.h - found
-- Looking for include file sys/endian.h
-- Looking for include file sys/endian.h - not found
-- Performing Test HAVE_BE64TOH_MACROS
-- Performing Test HAVE_BE64TOH_MACROS - Success
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER


-- Build files have been written to: /build/source/build
building
build flags: -j1 -l1 SHELL=/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash
[  0%] Generating auto/ui_events.generated.h, auto/ui_events_call.generated.h, auto/ui_events_remote.generated.h, auto/ui_events_bridge.generated.h, auto/api/private/ui_events_metadata.generated.h
/nix/store/5lwpysvm05n25prj969f7znx8mzja84y-luajit-2.1.0-beta3/bin/lua: bad light userdata pointer
stack traceback:
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_api_ui_events.lua:15: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:1225: src/nvim/auto/ui_events.generated.h] Error 1
make[2]: *** Deleting file 'src/nvim/auto/ui_events.generated.h'
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/vchimknrwxaf46k3w4vnvai6cq783q0b-neovim-unwrapped-0.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/1js0550xmkjy4lx7di4bilzbh1wm3ayc-neovim-0.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1js0550xmkjy4lx7di4bilzbh1wm3ayc-neovim-0.3.1.drv' failed
```

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.18.0, NixOS, 18.09pre149044.6afd19e699c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre149044.6afd19e699c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45026
