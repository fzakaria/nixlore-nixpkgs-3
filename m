From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: compiling Cuda >=9.2 fails, because of hardening flags
Date: Wed, 25 Mar 2020 09:29:06 +0000
Message-ID: <83348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83348
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Compiling cuda >=9.2 using clang is only possible if the `fortify` hardening flag is disabled.

This can be resolved by adding `hardeningDisable = [ "fortify" ];` to the derivation or by adjusting the compiler-wrapper to disable this flag when compiling CUDA. I have the needed changes to the wrapper, but believe this is not the right approach, because of heavy rebuilds and this issue being very specific and the wrapper can't distinguish between CUDA <9.2 and >= 9.2.

I am not sure if we want to change anything at all in nixpkgs, but I wanted to at least document the solution for this error.
**To Reproduce**
Steps to reproduce the behavior:
1. use some cuda code (I used [this](https://gist.github.com/dpiponi/1502434) for testing)
2. drop into an environment with cudatoolkit>=9.2 and clang (`nix-shell -p cudatoolkit_9_2 clang`)
3. execute `clang++ -x cuda example.cu  --cuda-gpu-arch=sm_70 -lcudart_static -ldl -lrt -pthread`

**Expected behavior**
build fails because of non-matching declarations.

**Screenshots**
```
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:431:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/strings.h:144:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/strings_fortified.h:23:8: error: exception specification in declaration does not match previous declaration
__NTH (bcopy (const void *__src, void *__dest, size_t __len))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/strings.h:38:13: note: previous declaration is here
extern void bcopy (const void *__src, void *__dest, size_t __n)
            ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:431:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/strings.h:144:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/strings_fortified.h:29:8: error: exception specification in declaration does not match previous declaration
__NTH (bzero (void *__dest, size_t __len))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/strings.h:42:13: note: previous declaration is here
extern void bzero (void *__s, size_t __n) __THROW __nonnull ((1));
            ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:31:8: error: exception specification in declaration does not match previous declaration
__NTH (memcpy (void *__restrict __dest, const void *__restrict __src,
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:42:14: note: previous declaration is here
extern void *memcpy (void *__restrict __dest, const void *__restrict __src,
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:38:8: error: exception specification in declaration does not match previous declaration
__NTH (memmove (void *__dest, const void *__src, size_t __len))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:46:14: note: previous declaration is here
extern void *memmove (void *__dest, const void *__src, size_t __n)
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:45:8: error: exception specification in declaration does not match previous declaration
__NTH (mempcpy (void *__restrict __dest, const void *__restrict __src,
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:377:14: note: previous declaration is here
extern void *mempcpy (void *__restrict __dest,
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:59:8: error: exception specification in declaration does not match previous declaration
__NTH (memset (void *__dest, int __ch, size_t __len))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:60:14: note: previous declaration is here
extern void *memset (void *__s, int __c, size_t __n) __THROW __nonnull ((1));
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:81:8: error: exception specification in declaration does not match previous declaration
__NTH (explicit_bzero (void *__dest, size_t __len))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:435:13: note: previous declaration is here
extern void explicit_bzero (void *__s, size_t __n) __THROW __nonnull ((1));
            ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:88:8: error: exception specification in declaration does not match previous declaration
__NTH (strcpy (char *__restrict __dest, const char *__restrict __src))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:121:14: note: previous declaration is here
extern char *strcpy (char *__restrict __dest, const char *__restrict __src)
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:95:8: error: exception specification in declaration does not match previous declaration
__NTH (stpcpy (char *__restrict __dest, const char *__restrict __src))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:451:14: note: previous declaration is here
extern char *stpcpy (char *__restrict __dest, const char *__restrict __src)
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:103:8: error: exception specification in declaration does not match previous declaration
__NTH (strncpy (char *__restrict __dest, const char *__restrict __src,
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:124:14: note: previous declaration is here
extern char *strncpy (char *__restrict __dest,
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:116:8: error: exception specification in declaration does not match previous declaration
__NTH (stpncpy (char *__dest, const char *__src, size_t __n))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:459:14: note: previous declaration is here
extern char *stpncpy (char *__restrict __dest,
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:126:8: error: exception specification in declaration does not match previous declaration
__NTH (strcat (char *__restrict __dest, const char *__restrict __src))
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:129:14: note: previous declaration is here
extern char *strcat (char *__restrict __dest, const char *__restrict __src)
             ^
In file included from <built-in>:1:
In file included from /nix/store/l4brpc1gv3msj519akmdpjf3pncz43af-clang-wrapper-7.1.0/resource-root/include/__clang_cuda_runtime_wrapper.h:211:
In file included from /nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:494:
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/bits/string_fortified.h:133:8: error: exception specification in declaration does not match previous declaration
__NTH (strncat (char *__restrict __dest, const char *__restrict __src,
       ^
/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include/string.h:132:14: note: previous declaration is here
extern char *strncat (char *__restrict __dest, const char *__restrict __src,
             ^
13 errors generated when compiling for sm_70.
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre217537.d96bd3394b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(holger): `""`
 - channels(root): `"nixos-20.09pre217537.d96bd3394b7, old-18.09.2574.a7e559a5504, unstable-20.09pre214294.1ddb140d95c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - clang
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83348
