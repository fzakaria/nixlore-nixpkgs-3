From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sun, 26 Apr 2020 18:33:37 +0000
Message-ID: <85951.c619601978@nixpkgs.nixlore.dev>
In-Reply-To: <85951@nixpkgs.nixlore.dev>
References: <85951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-619601978
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't understand why it's specifically `binutils` that triggers it but it seems like instance of https://bugzilla.redhat.com/show_bug.cgi?id=1811038 Indeed applying https://src.fedoraproject.org/rpms/coreutils/c/acfa9e81ec1baeea27c2c12f04b5b56c260a3af7?branch=master does fix the issue on the `rhash` archive.

The difference can be seen in the `config.log` of coreutils
- master
  ```
  configure:8523: checking for lchmod
  configure:8523: gcc -o conftest -g -O2   conftest.c  >&5
  conftest.c:84:1: error: unknown type name 'choke'
     84 | choke me
        | ^~~~~
  conftest.c:84:9: error: expected ';' before 'int'
     84 | choke me
        |         ^
        |         ;
  ......
     87 | int
        | ~~~      
  configure:8523: $? = 1
  ```
- this branch:
  ```
  configure:8523: checking for lchmod
  configure:8523: gcc -o conftest -g -O2   conftest.c  >&5
  /nix/store/1hf9d291zalp1c5ywx41ij09b88fdv54-binutils-2.34/bin/ld: /build/ccqVNKSd.o: in function `main':
  /build/coreutils-8.31/conftest.c:90: warning: lchmod is not implemented and will always fail
  configure:8523: $? = 0
  configure:8523: result: yes
  ```
I also guess something similar may affect other packages as well
but again no clue how this is related to `binutils` upgrade ¯\_(ツ)_/¯ or why the problem only shows up now.

EDIT: the configure check program is:
```C
#define PACKAGE_NAME "GNU coreutils"
#define PACKAGE_TARNAME "coreutils"
#define PACKAGE_VERSION "8.31"
#define PACKAGE_STRING "GNU coreutils 8.31"
#define PACKAGE_BUGREPORT "bug-coreutils@gnu.org"
#define PACKAGE_URL "https://www.gnu.org/software/coreutils/"
#define PACKAGE "coreutils"
#define VERSION "8.31"
#define STDC_HEADERS 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_MEMORY_H 1
#define HAVE_STRINGS_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_UNISTD_H 1
#define __EXTENSIONS__ 1
#define _ALL_SOURCE 1
#define _DARWIN_C_SOURCE 1
#define _GNU_SOURCE 1
#define _NETBSD_SOURCE 1
#define _OPENBSD_SOURCE 1
#define _POSIX_PTHREAD_SEMANTICS 1
#define __STDC_WANT_IEC_60559_ATTRIBS_EXT__ 1
#define __STDC_WANT_IEC_60559_BFP_EXT__ 1
#define __STDC_WANT_IEC_60559_DFP_EXT__ 1
#define __STDC_WANT_IEC_60559_FUNCS_EXT__ 1
#define __STDC_WANT_IEC_60559_TYPES_EXT__ 1
#define __STDC_WANT_LIB_EXT2__ 1
#define __STDC_WANT_MATH_SPEC_FUNCS__ 1
#define _TANDEM_SOURCE 1
#define _HPUX_ALT_XOPEN_SOCKET_API 1
#define HAVE_FSEEKO 1
#define _DARWIN_USE_64_BIT_INODE 1
#define _REENTRANT 1
#define _THREAD_SAFE 1
#define HAVE_FCHMOD 1
#define HAVE_PATHCONF 1
#define HAVE_BTOWC 1
#define HAVE_USELOCALE 1
#define HAVE_CANONICALIZE_FILE_NAME 1
#define HAVE_REALPATH 1
#define HAVE_READLINKAT 1
#define HAVE_CHOWN 1
#define HAVE_FCHOWN 1
#define HAVE_FCHDIR 1
#define HAVE_FDOPENDIR 1
#define HAVE_FACCESSAT 1
#define HAVE_EXPLICIT_BZERO 1
#define HAVE_POSIX_FADVISE 1
#define HAVE_FCHMODAT 1
/* end confdefs.h.  */
/* Define lchmod to an innocuous variant, in case <limits.h> declares lchmod.
   For example, HP-UX 11i <limits.h> declares gettimeofday.  */
#define lchmod innocuous_lchmod

/* System header to define __stub macros and hopefully few prototypes,
    which can conflict with char lchmod (); below.
    Prefer <limits.h> to <assert.h> if __STDC__ is defined, since
    <limits.h> exists even on freestanding compilers.  */

#ifdef __STDC__
# include <limits.h>
#else
# include <assert.h>
#endif

#undef lchmod

/* Override any GCC internal prototype to avoid an error.
   Use char because int might match the return type of a GCC
   builtin and then its argument prototype would still apply.  */
#ifdef __cplusplus
extern "C"
#endif
char lchmod ();
/* The GNU C library defines this for functions which it implements
    to always fail with ENOSYS.  Some functions are actually named
    something starting with __ and the normal name is an alias.  */
#if defined __stub_lchmod || defined __stub___lchmod
choke me
#endif

int
main ()
{
return lchmod ();
  ;
  return 0;
}
```
EDIT: Hmm, looking at why the test program fails / succeeds seems to come down to whether `__stub_lchmod` is defined by glibc - on master I see a definition in `include/gnu/stubs-64.h` which is absent from glibc built from this PR...
