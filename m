From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] glibc: 2.44-94 -> 2.44-109
Date: Thu, 24 Dec 2026 09:42:30 +0000
Message-ID: <606832.patch.7781a0b9fc93@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/7781a0b9fc937c428847232558a2c509208398f7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix CVE-2026-121757, CVE-2026-136270, CVE-2026-145112, CVE-2026-148716,
    CVE-2026-146837

(cherry picked from commit 3732a4e0fbcde4271e8f0548cd248234af739a2c)
---
 .../libraries/glibc/2.44-master.patch         | 2301 +++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |    4 +-
 2 files changed, 2303 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.44-master.patch b/pkgs/development/libraries/glibc/2.44-master.patch
index 649be1fdc349..d2ed754340a2 100644
--- a/pkgs/development/libraries/glibc/2.44-master.patch
+++ b/pkgs/development/libraries/glibc/2.44-master.patch
@@ -13256,3 +13256,2304 @@ index 0000000000..efc2e7804f
 +}
 +
 +#include <support/test-driver.c>
+
+commit a19add984c222ca8da3a788990126a05e358b97f
+Author: Florian Weimer <fweimer@redhat.com>
+Date:   Fri Dec 4 18:25:12 2026 +0100
+
+    CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP949 decode error (bug 35016)
+    
+    The call to ksc5601_to_ucs4 advances inptr if the U+327E character is
+    encountered.  If //IGNORE is active, STANDARD_FROM_LOOP_ERR_HANDLER
+    (2) advances inptr again, stepping after the end of the buffer.
+    Restore the previous inptr value before reporting errors.  Passing
+    zero to STANDARD_FROM_LOOP_ERR_HANDLER on a U+327E character would not
+    result in the expected behavior for the non-//IGNORE case.
+    
+    Reported-by: Dickson Wu (SEAL & CertiK)
+    Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    (cherry picked from commit ceaaea8ac1c18c829db40be6cee4895d03d905b3)
+
+diff --git a/NEWS b/NEWS
+index 7fd856eef7..7ca51f273f 100644
+--- a/NEWS
++++ b/NEWS
+@@ -101,6 +101,8 @@ The following bugs are resolved with this release:
+     (CVE-2026-100290)
+   [34993] glob: double free in prefix_array after a memory allocation
+     failure (CVE-2026-126765)
++  [35016] CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP949
++    decode error
+   [35052] math: erfc raises spurious underflow
+   [35053] math: math: lgammaf@GLIBC_2.23 writes to signgam since 2.43
+ 
+diff --git a/iconvdata/Makefile b/iconvdata/Makefile
+index f05dfe10bf..898050e005 100644
+--- a/iconvdata/Makefile
++++ b/iconvdata/Makefile
+@@ -77,7 +77,7 @@ tests = bug-iconv1 bug-iconv2 tst-loading tst-e2big tst-iconv4 bug-iconv4 \
+ 	bug-iconv10 bug-iconv11 bug-iconv12 tst-iconv-big5-hkscs-to-2ucs4 \
+ 	bug-iconv13 bug-iconv14 bug-iconv15 \
+ 	tst-iconv-ibm1390 tst-iconv-iso-2022-cn-ext tst-bug33980 \
+-	tst-jisx0213-progress
++	tst-jisx0213-progress tst-bug35016
+ ifeq ($(have-thread-library),yes)
+ tests += bug-iconv3
+ endif
+@@ -336,6 +336,8 @@ $(objpfx)tst-iconv-iso-2022-cn-ext.out: $(addprefix $(objpfx), $(gconv-modules))
+ 					$(addprefix $(objpfx),$(modules.so))
+ $(objpfx)tst-bug33980.out: $(addprefix $(objpfx), $(gconv-modules)) \
+ 			   $(addprefix $(objpfx),$(modules.so))
++$(objpfx)tst-bug35016.out: $(addprefix $(objpfx), $(gconv-modules)) \
++			   $(addprefix $(objpfx),$(modules.so))
+ $(objpfx)tst-jisx0213-progress.out: \
+   $(addprefix $(objpfx), $(gconv-modules)) $(addprefix $(objpfx),$(modules.so))
+ $(objpfx)tst-iconv-ibm1390.out: $(addprefix $(objpfx), $(gconv-modules)) \
+diff --git a/iconvdata/tst-bug35016.c b/iconvdata/tst-bug35016.c
+new file mode 100644
+index 0000000000..aa443f17aa
+--- /dev/null
++++ b/iconvdata/tst-bug35016.c
+@@ -0,0 +1,80 @@
++/* Test that UHC/CP949 decoder stops reading at error (bug 35016).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <errno.h>
++#include <iconv.h>
++#include <string.h>
++#include <support/check.h>
++#include <support/next_to_fault.h>
++
++static int
++do_test (void)
++{
++  struct support_next_to_fault ntf
++    = support_next_to_fault_allocate (2);
++  memcpy (ntf.buffer, "\xa2\xe8", 2);
++
++  /* Test that EILSEQ reporting does not change the input position.  */
++  {
++    iconv_t cd = iconv_open ("UTF-8", "UHC");
++    TEST_VERIFY_EXIT (cd != (iconv_t) -1);
++
++    char out_storage[64];
++    char *inbuf = ntf.buffer;
++    size_t inbytesleft = 2;
++    char *outbuf = out_storage;
++    size_t outbytesleft = sizeof (out_storage);
++    errno = 0;
++    TEST_COMPARE (iconv (cd, &inbuf, &inbytesleft, &outbuf, &outbytesleft),
++                  (size_t) -1);
++    TEST_COMPARE (errno, EILSEQ);
++    TEST_VERIFY (inbuf == ntf.buffer);
++    TEST_COMPARE (inbytesleft, 2);
++    TEST_VERIFY (outbuf == out_storage);
++    TEST_COMPARE (outbytesleft, sizeof (out_storage));
++
++    TEST_COMPARE (iconv_close (cd), 0);
++  }
++
++  /* Test that the decode error advances the input pointer only once.  */
++  {
++    iconv_t cd = iconv_open ("UTF-8//IGNORE", "UHC");
++    TEST_VERIFY_EXIT (cd != (iconv_t) -1);
++
++    char out_storage[64];
++    char *inbuf = ntf.buffer;
++    size_t inbytesleft = 2;
++    char *outbuf = out_storage;
++    size_t outbytesleft = sizeof (out_storage);
++    errno = 0;
++    TEST_COMPARE (iconv (cd, &inbuf, &inbytesleft, &outbuf, &outbytesleft),
++                  (size_t) -1);
++    TEST_COMPARE (errno, EILSEQ);
++    TEST_VERIFY (inbuf == ntf.buffer + 2);
++    TEST_COMPARE (inbytesleft, 0);
++    TEST_VERIFY (outbuf == out_storage);
++    TEST_COMPARE (outbytesleft, sizeof (out_storage));
++
++    TEST_COMPARE (iconv_close (cd), 0);
++  }
++
++  support_next_to_fault_free (&ntf);
++  return 0;
++}
++
++#include <support/test-driver.c>
+diff --git a/iconvdata/uhc.c b/iconvdata/uhc.c
+index 8477aeb0cf..18e904309b 100644
+--- a/iconvdata/uhc.c
++++ b/iconvdata/uhc.c
+@@ -3133,11 +3133,14 @@ static const char uhc_hangul_from_ucs[11172][2] =
+ 	  }								      \
+ 	else								      \
+ 	  {								      \
++	    /* ksc5601_to_ucs4 conditionally advances inptr.  */	      \
++	    const unsigned char *oldinptr = inptr;			      \
+ 	    ch = ksc5601_to_ucs4 (&inptr, 2, 0x80);			      \
+-	    if (__builtin_expect (ch == __UNKNOWN_10646_CHAR, 0)	      \
+-		|| __builtin_expect (ch == 0x327e, 0))			      \
++	    if (__glibc_unlikely (ch == __UNKNOWN_10646_CHAR)		      \
++		|| __glibc_unlikely (ch == 0x327e))			      \
+ 	      {								      \
+ 		/* Illegal.  */						      \
++		inptr = oldinptr;					      \
+ 		STANDARD_FROM_LOOP_ERR_HANDLER (2);			      \
+ 	      }								      \
+ 	  }								      \
+
+commit 437d009e01a1d41235864413abd91e2ea5d05cf1
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Thu Dec 10 08:48:24 2026 -0600
+
+    nptl: Restore the caller's cancellation state in sem_open (BZ 35054)
+    
+    Commit cf51d18b9d assigned the return value of __pthread_setcancelstate
+    (always 0) to the variable holding the saved state, so sem_open always
+    sets the cancellation state to 0 on return: PTHREAD_CANCEL_ENABLE on
+    Linux and PTHREAD_CANCEL_DISABLE on Hurd.
+    
+    Checked on aarch64-linux-gnu.
+    
+    (cherry picked from commit df151c9a56d46763395d5ab7ba7edbfe7f62726c)
+
+diff --git a/NEWS b/NEWS
+index 7ca51f273f..ce1c8100d5 100644
+--- a/NEWS
++++ b/NEWS
+@@ -105,6 +105,7 @@ The following bugs are resolved with this release:
+     decode error
+   [35052] math: erfc raises spurious underflow
+   [35053] math: math: lgammaf@GLIBC_2.23 writes to signgam since 2.43
++  [35054] nptl: sem_open enables cancelation
+ 
+ Version 2.44
+ 
+diff --git a/sysdeps/pthread/Makefile b/sysdeps/pthread/Makefile
+index d0f3cd59ac..fff46fc917 100644
+--- a/sysdeps/pthread/Makefile
++++ b/sysdeps/pthread/Makefile
+@@ -257,6 +257,7 @@ tests += \
+   tst-sem16 \
+   tst-sem18 \
+   tst-sem19 \
++  tst-sem20 \
+   tst-setuid3 \
+   tst-signal1 \
+   tst-signal2 \
+diff --git a/sysdeps/pthread/sem_open.c b/sysdeps/pthread/sem_open.c
+index 58e11a4411..642e74aa34 100644
+--- a/sysdeps/pthread/sem_open.c
++++ b/sysdeps/pthread/sem_open.c
+@@ -44,7 +44,8 @@ __sem_open (const char *name, int oflag, ...)
+     }
+ 
+   /* Disable asynchronous cancellation.  */
+-  int state = __pthread_setcancelstate (PTHREAD_CANCEL_DISABLE, &state);
++  int state;
++  __pthread_setcancelstate (PTHREAD_CANCEL_DISABLE, &state);
+ 
+   /* If the semaphore object has to exist simply open it.  */
+   if ((oflag & O_CREAT) == 0 || (oflag & O_EXCL) == 0)
+diff --git a/sysdeps/pthread/tst-sem20.c b/sysdeps/pthread/tst-sem20.c
+new file mode 100644
+index 0000000000..eef33d8272
+--- /dev/null
++++ b/sysdeps/pthread/tst-sem20.c
+@@ -0,0 +1,71 @@
++/* Check that sem_open preserves the thread cancellation state (BZ 35054).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <errno.h>
++#include <fcntl.h>
++#include <limits.h>
++#include <pthread.h>
++#include <semaphore.h>
++#include <stdlib.h>
++#include <unistd.h>
++#include <support/check.h>
++#include <support/support.h>
++
++static void
++check_cancelstate (int state)
++{
++  int old;
++  TEST_COMPARE (pthread_setcancelstate (state, &old), 0);
++  TEST_COMPARE (old, state);
++}
++
++static void
++check_sem_open (const char *name, int state)
++{
++  TEST_COMPARE (pthread_setcancelstate (state, NULL), 0);
++
++  sem_t *s = sem_open (name, O_CREAT | O_EXCL, 0600, 0);
++  if (s == SEM_FAILED)
++    {
++      if (errno == ENOSYS || errno == EACCES)
++	FAIL_UNSUPPORTED ("sem_open not supported or not allowed: %m");
++      FAIL_EXIT1 ("sem_open: %m");
++    }
++  check_cancelstate (state);
++  TEST_COMPARE (sem_close (s), 0);
++  TEST_COMPARE (sem_unlink (name), 0);
++
++  /* The failure paths must restore the cancellation state as well.  */
++  TEST_VERIFY (sem_open (name, O_CREAT, 0600, SEM_VALUE_MAX + 1U)
++	       == SEM_FAILED);
++  check_cancelstate (state);
++}
++
++static int
++do_test (void)
++{
++  char *name = xasprintf ("/glibc-tst-sem20-%d", (int) getpid ());
++
++  check_sem_open (name, PTHREAD_CANCEL_DISABLE);
++  check_sem_open (name, PTHREAD_CANCEL_ENABLE);
++
++  free (name);
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit 72f64a83d56c1cf5108b6d991d5750e00570944b
+Author: Bruno Haible <bruno@clisp.org>
+Date:   Wed Dec 2 18:53:08 2026 +0100
+
+    Fix MB_CUR_MAX in locales with stateful converters. [BZ #35092]
+    
+    * localedata/charmaps/CP1255: Set mb_cur_max to 3.
+    * localedata/charmaps/CP1258: Set mb_cur_max to 2.
+    
+    (cherry picked from commit 622b721b2376ca512bcc4e671c26f1de9555d9a8)
+
+diff --git a/NEWS b/NEWS
+index ce1c8100d5..16c0330c78 100644
+--- a/NEWS
++++ b/NEWS
+@@ -106,6 +106,8 @@ The following bugs are resolved with this release:
+   [35052] math: erfc raises spurious underflow
+   [35053] math: math: lgammaf@GLIBC_2.23 writes to signgam since 2.43
+   [35054] nptl: sem_open enables cancelation
++  [35092] localedata: wcrtomb() in CP1255 and CP1258 locales writes 2
++    bytes, exceeding MB_CUR_MAX==1
+ 
+ Version 2.44
+ 
+diff --git a/localedata/charmaps/CP1255 b/localedata/charmaps/CP1255
+index 09b92199f3..acb63b1191 100644
+--- a/localedata/charmaps/CP1255
++++ b/localedata/charmaps/CP1255
+@@ -1,6 +1,8 @@
+ <code_set_name> CP1255
+ <comment_char> %
+ <escape_char> /
++<mb_cur_min> 1
++<mb_cur_max> 3
+ % version: 1.0
+ %  source: UNICODE 1.0
+ 
+diff --git a/localedata/charmaps/CP1258 b/localedata/charmaps/CP1258
+index 2166c21938..0a368448f5 100644
+--- a/localedata/charmaps/CP1258
++++ b/localedata/charmaps/CP1258
+@@ -1,6 +1,8 @@
+ <code_set_name> CP1258
+ <comment_char> %
+ <escape_char> /
++<mb_cur_min> 1
++<mb_cur_max> 2
+ % automatically generated from the charDB
+ 
+ CHARMAP
+
+commit dbfe61f146a2360cae7c1a02f1b2df7cdb053269
+Author: Ozgun Kultekin <ozgunkultekin@gmail.com>
+Date:   Mon Nov 9 06:03:26 2026 +0000
+
+    intl: Ignore OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-136270)
+    
+    OUTPUT_CHARSET selects the iconv target charset for every translated
+    message, including translated printf format strings.  Re-encoding a
+    translation into a charset that is not ASCII-compatible (ISO-2022-*,
+    EBCDIC, UTF-7) can produce '%' bytes that did not exist in the
+    translation, or leave the result unterminated, so a setuid program's
+    invoker could inject printf directives into its messages.
+    
+    Add OUTPUT_CHARSET to UNSECURE_ENVVARS so that it is removed from the
+    environment of AT_SECURE processes, and read it with
+    __libc_secure_getenv in get_output_charset for programs that set it
+    again after startup.
+    
+    Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
+    Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    Reviewed-by: Carlos O'Donell <carlos@redhat.com>
+    Reviewed-by: Siddhesh Poyarekar <siddhesh@gotplt.org>
+    (cherry picked from commit 360590d3b2339f1418e82806c334a3dffc7313e7)
+
+diff --git a/intl/dcigettext.c b/intl/dcigettext.c
+index e9611dae7a..fe10567f22 100644
+--- a/intl/dcigettext.c
++++ b/intl/dcigettext.c
+@@ -1481,7 +1481,17 @@ get_output_charset (struct binding *domainbinding)
+ 
+       if (!output_charset_cached)
+ 	{
+-	  const char *value = getenv ("OUTPUT_CHARSET");
++	  /* OUTPUT_CHARSET selects the iconv target of every translated
++	     message, including translated printf format strings.  Re-encoding
++	     into a non-ASCII-compatible charset (ISO-2022-*, EBCDIC) can turn
++	     ordinary letters into '%' directives, so an AT_SECURE program must
++	     not let its caller choose it (the variable is also listed in
++	     UNSECURE_ENVVARS).  */
++# ifdef _LIBC
++	  const char *value = __libc_secure_getenv ("OUTPUT_CHARSET");
++# else
++	  const char *value = ENABLE_SECURE ? NULL : getenv ("OUTPUT_CHARSET");
++# endif
+ 
+ 	  if (value != NULL && value[0] != '\0')
+ 	    {
+diff --git a/sysdeps/generic/unsecvars.h b/sysdeps/generic/unsecvars.h
+index 33755179f3..d594752427 100644
+--- a/sysdeps/generic/unsecvars.h
++++ b/sysdeps/generic/unsecvars.h
+@@ -32,6 +32,7 @@
+   "MALLOC_TRIM_THRESHOLD_\0"						      \
+   "NIS_PATH\0"								      \
+   "NLSPATH\0"								      \
++  "OUTPUT_CHARSET\0"							      \
+   "RESOLV_HOST_CONF\0"							      \
+   "RES_OPTIONS\0"							      \
+   "TMPDIR\0"								      \
+
+commit d873791af3f92407f8626ffbe93a225baf6c4f25
+Author: Ozgun Kultekin <ozgunkultekin@gmail.com>
+Date:   Wed Nov 25 06:34:13 2026 +0000
+
+    intl: Add test for OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-136270)
+    
+    tst-gettext-output-charset-secure re-executes itself as an SGID program
+    with OUTPUT_CHARSET set and checks that the variable is removed from
+    the environment and ignored by gettext even if the program sets it
+    again.
+    
+    Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
+    Reviewed-by: Siddhesh Poyarekar <siddhesh@gotplt.org>
+    (cherry picked from commit 1f8c1acf541900086c021a7f8d885a2545f1d637)
+
+diff --git a/intl/Makefile b/intl/Makefile
+index 2547de2744..087c179f03 100644
+--- a/intl/Makefile
++++ b/intl/Makefile
+@@ -61,7 +61,11 @@ $(objpfx)plural.o: $(objpfx)plural.c
+ ifeq ($(run-built-tests),yes)
+ ifeq (yes,$(build-shared))
+ ifneq ($(strip $(MSGFMT)),:)
+-tests += tst-gettext-path-traversal
++tests += \
++  tst-gettext-output-charset-secure \
++  tst-gettext-path-traversal \
++  # tests
++tests-static += tst-gettext-output-charset-secure
+ tests-special += \
+ 	$(objpfx)tst-translit.out \
+ 	$(objpfx)tst-gettext.out \
+@@ -95,6 +99,18 @@ $(codeset_mo): tstcodeset.po
+ 	msgfmt -o $@T $<
+ 	mv -f $@T $@
+ 
++outcharset_mo = $(objpfx)domaindir/de_DE/LC_MESSAGES/outcharset.mo
++
++$(outcharset_mo): tstoutcharset.po
++	$(make-target-directory)
++	msgfmt -o $@T $<
++	mv -f $@T $@
++
++# The test compares against iconv and needs the gconv modules configuration
++# of the build tree, which is otherwise only generated by other subdirs.
++include ../gen-gconv-modules.mk
++$(objpfx)tst-gettext-output-charset-secure.out: $(gen-gconv-modules)
++
+ $(objpfx)mtrace-tst-gettext.out: $(objpfx)tst-gettext.out
+ 	$(common-objpfx)malloc/mtrace $(objpfx)tst-gettext.mtrace > $@; \
+ 	$(evaluate-test)
+@@ -127,6 +143,7 @@ $(objpfx)tst-codeset.out: $(codeset_mo)
+ $(objpfx)tst-gettext3.out: $(codeset_mo)
+ $(objpfx)tst-gettext5.out: $(codeset_mo)
+ $(objpfx)tst-gettext-path-traversal.out: $(codeset_mo)
++$(objpfx)tst-gettext-output-charset-secure.out: $(outcharset_mo)
+ endif
+ 
+ LOCALES := de_DE.ISO-8859-1 de_DE.UTF-8 en_US.ANSI_X3.4-1968 fr_FR.ISO-8859-1 \
+@@ -142,6 +159,7 @@ $(objpfx)tst-gettext5.out: $(gen-locales)
+ $(objpfx)tst-gettext6.out: $(gen-locales)
+ $(objpfx)tst-gettext-c-utf8.out: $(gen-locales)
+ $(objpfx)tst-gettext-path-traversal.out: $(gen-locales)
++$(objpfx)tst-gettext-output-charset-secure.out: $(gen-locales)
+ $(objpfx)tst-translit.out: $(gen-locales)
+ endif
+ 
+@@ -163,6 +181,8 @@ CFLAGS-tst-gettext5.c += -DOBJPFX=\"$(objpfx)\"
+ CFLAGS-tst-gettext6.c += -DOBJPFX=\"$(objpfx)\"
+ CFLAGS-tst-plural-eval.c += -DOBJPFX=\"$(objpfx)\"
+ CFLAGS-tst-gettext-path-traversal.c += -DOBJPFX=\"$(objpfx)\"
++CFLAGS-tst-gettext-output-charset-secure.c += -DOBJPFX=\"$(objpfx)\" \
++  -DLOCPATH_DIR=\"$(common-objpfx)localedata\"
+ 
+ ifeq ($(have-thread-library),yes)
+ ifeq (yes,$(build-shared))
+diff --git a/intl/tst-gettext-output-charset-secure.c b/intl/tst-gettext-output-charset-secure.c
+new file mode 100644
+index 0000000000..61f4b29fb9
+--- /dev/null
++++ b/intl/tst-gettext-output-charset-secure.c
+@@ -0,0 +1,105 @@
++/* Test that OUTPUT_CHARSET is ignored in AT_SECURE programs.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++/* OUTPUT_CHARSET selects the charset that every translated message,
++   including translated printf formats, is converted to.  The invoker
++   of a set-user-ID or set-group-ID program must not be able to choose
++   it.  The test re-executes itself as an SGID program with
++   OUTPUT_CHARSET set and checks that the variable is removed from the
++   environment and that gettext ignores it even if the program sets it
++   again.  The catalog and the locale both use UTF-8, so the expected
++   translation needs no gconv module (GCONV_PATH is ignored in the
++   SGID child as well).  */
++
++#include <libintl.h>
++#include <locale.h>
++#include <stdint.h>
++#include <stdlib.h>
++#include <string.h>
++#include <unistd.h>
++#include <support/capture_subprocess.h>
++#include <support/check.h>
++#include <support/support.h>
++#include <support/test-driver.h>
++
++static char MAGIC_ARGUMENT[] = "run-actual-test";
++
++/* ASCII is a builtin gconv charset; with it the translation differs
++   from the UTF-8 one.  */
++static const char output_charset[] = "ANSI_X3.4-1968//TRANSLIT";
++static const char cheese_utf8[] = "K\303\244se";
++
++static const char *
++translate (void)
++{
++  unsetenv ("LANGUAGE");
++  xsetlocale (LC_ALL, "de_DE.UTF-8");
++  textdomain ("outcharset");
++  bindtextdomain ("outcharset", OBJPFX "domaindir");
++  return gettext ("cheese");
++}
++
++static int
++do_test (void)
++{
++  /* Sanity check: without AT_SECURE, OUTPUT_CHARSET is used.  */
++  TEST_VERIFY_EXIT (setenv ("OUTPUT_CHARSET", output_charset, 1) == 0);
++  const char *s = translate ();
++  TEST_VERIFY (strcmp (s, "cheese") != 0);
++  TEST_VERIFY (strcmp (s, cheese_utf8) != 0);
++  for (const char *p = s; *p != '\0'; ++p)
++    TEST_VERIFY ((unsigned char) *p < 0x80);
++
++  support_capture_subprogram_self_sgid (MAGIC_ARGUMENT);
++
++  return 0;
++}
++
++static void
++alternative_main (int argc, char **argv)
++{
++  if (argc == 2 && strcmp (argv[1], MAGIC_ARGUMENT) == 0)
++    {
++      if (getgid () == getegid ())
++	/* This can happen if the file system is mounted nosuid.  */
++	FAIL_UNSUPPORTED ("SGID failed: GID and EGID match (%jd)\n",
++			  (intmax_t) getgid ());
++
++      /* The dynamic loader removes OUTPUT_CHARSET (and LOCPATH) from
++	 the environment of AT_SECURE programs.  */
++      if (getenv ("OUTPUT_CHARSET") != NULL)
++	FAIL_EXIT (3, "OUTPUT_CHARSET not filtered out: %s\n",
++		   getenv ("OUTPUT_CHARSET"));
++
++      /* gettext must ignore the variable even if the program puts it
++	 back.  LOCPATH is trusted here because the program sets it.  */
++      if (setenv ("OUTPUT_CHARSET", output_charset, 1) != 0
++	  || setenv ("LOCPATH", LOCPATH_DIR, 1) != 0)
++	FAIL_EXIT (4, "setenv failed\n");
++
++      const char *s = translate ();
++      if (strcmp (s, cheese_utf8) != 0)
++	FAIL_EXIT (5, "unexpected translation \"%s\"\n", s);
++
++      support_record_failure_barrier ();
++      exit (EXIT_SUCCESS);
++    }
++}
++
++#define PREPARE alternative_main
++#include <support/test-driver.c>
+diff --git a/intl/tstoutcharset.po b/intl/tstoutcharset.po
+new file mode 100644
+index 0000000000..48b4c6e332
+--- /dev/null
++++ b/intl/tstoutcharset.po
+@@ -0,0 +1,14 @@
++msgid ""
++msgstr ""
++"MIME-Version: 1.0\n"
++"Content-Type: text/plain; charset=UTF-8\n"
++"Content-Transfer-Encoding: 8bit\n"
++"Plural-Forms: nplurals=2; plural=(n != 1);\n"
++
++msgid "cheese"
++msgstr "Käse"
++
++msgid "%d file"
++msgid_plural "%d files"
++msgstr[0] "%d Datei"
++msgstr[1] "%d Dateien"
+
+commit 9bbe41b6a03d0f960598c1957ccc31d58178c49a
+Author: Aurelien Jarno <aurelien@aurel32.net>
+Date:   Sat Dec 12 20:39:46 2026 +0100
+
+    support: Link links-dso-program with -Wl,--no-as-needed
+    
+    Since commit fff40098b071 ("support: Also put libaudit, libcap into the
+    testroot if present"), links-dso-program is linked against libaudit and libcap
+    if available. However, neither library is directly used by the program, so
+    linkers using --as-needed by default omit them from DT_NEEDED.
+    
+    Pass -Wl,--no-as-needed when linking links-dso-program to ensure that both
+    libraries are retained as dependencies. This fixes tst-nscd-basic on such
+    systems.
+    
+    Reviewed-by: Florian Weimer <fweimer@redhat.com>
+
+diff --git a/support/Makefile b/support/Makefile
+index 87eeb8199f..2a0063a402 100644
+--- a/support/Makefile
++++ b/support/Makefile
+@@ -327,6 +327,8 @@ LINKS_DSO_PROGRAM = links-dso-program
+ LDLIBS-links-dso-program = -lstdc++ $(gnulib) $(libgcc_s) $(libunwind)
+ endif
+ 
++LDFLAGS-$(LINKS_DSO_PROGRAM) += -Wl,--no-as-needed
++
+ ifeq (yes,$(have-selinux))
+ LDLIBS-$(LINKS_DSO_PROGRAM) += -lselinux
+ endif
+
+commit 30ff431b19ff87d122dcfab5b6f44fca7361f053
+Author: Aurelien Jarno <aurelien@aurel32.net>
+Date:   Sat Dec 12 21:22:01 2026 +0100
+
+    nscd: Run tst-nscd-basic in a network namespace
+    
+    This ensures that the test does not accidentally use a name server
+    running on 127.0.0.1, causing it to fail.
+    
+    Reviewed-by: Florian Weimer <fweimer@redhat.com>
+
+diff --git a/nscd/tst-nscd-basic.c b/nscd/tst-nscd-basic.c
+index 2ce1fece60..14f5b57d0b 100644
+--- a/nscd/tst-nscd-basic.c
++++ b/nscd/tst-nscd-basic.c
+@@ -447,6 +447,8 @@ all_tests (void *ignored)
+ static int
+ do_test (void)
+ {
++  support_enter_network_namespace ();
++
+   setup_files ();
+ 
+   /* First run the tests without nscd running, to check that the test
+
+commit 7a7432bf063144d8b581fb62b64bbb13daa12ddd
+Author: DJ Delorie <dj@redhat.com>
+Date:   Mon Dec 14 19:53:37 2026 -0500
+
+    posix: Fix double free in re_copy_regs (BZ 35136, CVE-2026-145112)
+    
+    This is similar to 2a605083deb2c26e93b3be9943f5139e932c9f96 (BZ 34991)
+    
+    If memory is freed, the re_registers struct must not also contain a
+    pointer to that memory, else the application will free it again.  In
+    the malloc case, clear the field so it won't be re-freed.  In the
+    realloc case, fill the field when the realloc succeeds instead of
+    waiting.  A failed realloc leaves the old pointer valid so it must
+    remain in the struct to be freed later.
+    
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanellla@linaro.org>
+    (cherry picked from commit 99fe2488cf890734b900bc825183f80e59c62fa8)
+
+diff --git a/NEWS b/NEWS
+index 16c0330c78..162377058e 100644
+--- a/NEWS
++++ b/NEWS
+@@ -108,6 +108,8 @@ The following bugs are resolved with this release:
+   [35054] nptl: sem_open enables cancelation
+   [35092] localedata: wcrtomb() in CP1255 and CP1258 locales writes 2
+     bytes, exceeding MB_CUR_MAX==1
++  [35136] regex: double free after partial realloc failure in
++    re_copy_regs (CVE-2026-145112)
+ 
+ Version 2.44
+ 
+diff --git a/posix/Makefile b/posix/Makefile
+index b672f5cad4..d31bcabf5a 100644
+--- a/posix/Makefile
++++ b/posix/Makefile
+@@ -312,6 +312,7 @@ tests := \
+   tst-regcomp-truncated \
+   tst-regex \
+   tst-regex2 \
++  tst-regexec-regs-free \
+   tst-regexloc \
+   tst-rxspencer \
+   tst-rxspencer-no-utf8 \
+diff --git a/posix/regexec.c b/posix/regexec.c
+index cf1d405018..af71fb88ca 100644
+--- a/posix/regexec.c
++++ b/posix/regexec.c
+@@ -476,6 +476,7 @@ re_copy_regs (struct re_registers *regs, regmatch_t *pmatch, Idx nregs,
+       if (__glibc_unlikely (regs->end == NULL))
+ 	{
+ 	  re_free (regs->start);
++	  regs->start = NULL;
+ 	  return REGS_UNALLOCATED;
+ 	}
+       regs->num_regs = need_regs;
+@@ -488,16 +489,14 @@ re_copy_regs (struct re_registers *regs, regmatch_t *pmatch, Idx nregs,
+ 	{
+ 	  regoff_t *new_start = re_realloc (regs->start, regoff_t, need_regs);
+ 	  regoff_t *new_end;
+-	  if (__glibc_unlikely (new_start == NULL))
+-	    return REGS_UNALLOCATED;
++	  if (new_start != NULL)
++	    regs->start = new_start;
+ 	  new_end = re_realloc (regs->end, regoff_t, need_regs);
+-	  if (__glibc_unlikely (new_end == NULL))
+-	    {
+-	      re_free (new_start);
+-	      return REGS_UNALLOCATED;
+-	    }
+-	  regs->start = new_start;
+-	  regs->end = new_end;
++	  if (new_end != NULL)
++	    regs->end = new_end;
++	  if (__glibc_unlikely (new_start == NULL
++				|| new_end == NULL))
++	    return REGS_UNALLOCATED;
+ 	  regs->num_regs = need_regs;
+ 	}
+     }
+diff --git a/posix/tst-regexec-regs-free.c b/posix/tst-regexec-regs-free.c
+new file mode 100644
+index 0000000000..a186c67c81
+--- /dev/null
++++ b/posix/tst-regexec-regs-free.c
+@@ -0,0 +1,209 @@
++/* Test regexec regs with injected allocation failures (bug 35136).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++/* This test invokes regexec failing one memory allocation in each
++   call.  We test that neither of the pointers in the "regs" structure
++   after the call, was one of the pointers freed due to the failed
++   alloc.  */
++
++#include <errno.h>
++#include <regex.h>
++#include <stdbool.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <malloc.h>
++#include <string.h>
++#include <support/check.h>
++#include <support/support.h>
++#include <support/xdlfcn.h>
++
++static void *(*real_malloc) (size_t);
++static void *(*real_realloc) (void *, size_t);
++static void (*real_free) (void *);
++
++/* This must be a constructor in case malloc et al are called before
++   main.  */
++static void __attribute__ ((constructor))
++resolve_allocator (void)
++{
++  real_malloc = xdlsym (RTLD_NEXT, "malloc");
++  real_realloc = xdlsym (RTLD_NEXT, "realloc");
++  real_free = xdlsym (RTLD_NEXT, "free");
++}
++
++/* Number of malloc/realloc calls we've made.  */
++static int alloc_count = 1;
++/* Which call to artificially fail.  */
++static int alloc_to_fail = -1;
++
++static struct free_list_t {
++  struct free_list_t *next;
++} *free_list = NULL;
++
++static int
++fail_this_allocation (void)
++{
++  unsigned int count = alloc_count;
++  alloc_count = count + 1;
++  return count == alloc_to_fail;
++}
++
++static void
++set_to_fail (unsigned int which)
++{
++  alloc_to_fail = which;
++  alloc_count = 0;
++
++  /* To speed up the test, only record chunks that were freed during
++     this iteration.  */
++  free_list = NULL;
++}
++
++static void
++set_no_fails (void)
++{
++  alloc_to_fail = -1;
++  alloc_count = 1;
++}
++
++void *
++malloc (size_t size)
++{
++  if (fail_this_allocation ())
++    {
++      errno = ENOMEM;
++      return NULL;
++    }
++  void *p = real_malloc (size);
++  return p;
++}
++
++void *
++realloc (void *ptr, size_t size)
++{
++  if (fail_this_allocation ())
++    {
++      errno = ENOMEM;
++      return NULL;
++    }
++
++  /* Always do malloc/copy/free so that all pointers are unique.  */
++  void *p = real_malloc (size);
++  if (p == NULL)
++    return p;
++  size_t old_sz = malloc_usable_size (ptr);
++  memcpy (p, ptr, (size < old_sz) ? size : old_sz);
++  /* This is the fake free, below.  */
++  free (ptr);
++  return p;
++}
++
++static bool
++was_freed (void *ptr)
++{
++  struct free_list_t *fp = free_list;
++  while (fp != NULL)
++    {
++      if (fp == ptr)
++	return true;
++      fp = fp->next;
++    }
++  return false;
++}
++
++void
++free (void *ptr)
++{
++  if (ptr == NULL)
++    return;
++
++  /* This is the core of the test - if a double free is detected while
++     we're running the test, fail.  Do not fail for double free
++     outside the test code.  */
++  if (was_freed (ptr) && alloc_to_fail >= 0)
++    {
++      FAIL ("double free detected");
++      return;
++    }
++
++  /* Don't actually free it, just add it to the list, so we know every
++     allocation gives a unique pointer.  */
++  struct free_list_t *fp = (struct free_list_t *)ptr;
++  fp->next = free_list;
++  free_list = fp;
++}
++
++static int
++do_test (void)
++{
++  struct re_pattern_buffer pattern = {0};
++  struct re_registers regs = {0};
++  char expr[] = "(a)(b)(c)";
++  char input[] = "_abc_";
++
++  re_set_syntax (RE_SYNTAX_POSIX_EXTENDED);
++  const char *error = re_compile_pattern (expr, strlen (expr), &pattern);
++  TEST_VERIFY (error == NULL);
++
++  int which_fails;
++
++  /* There are about 13 allocations in re_search.  */
++
++  /* This loop tests the realloc case in re_copy_regs.  */
++  for (which_fails = 2; which_fails < 20; which_fails ++)
++    {
++      set_to_fail (which_fails);
++      /* We allocate these buffers here, and free them after.  The
++	 bug caused one of these to be freed after a failed
++	 realloc, but not removed from the regs structure.  */
++      regoff_t *start = xmalloc (sizeof (regoff_t));
++      regoff_t *end = xmalloc (sizeof (regoff_t));
++      /* The pattern needs >=4 regs, but we're giving it 1, so a
++	 realloc will be required.  */
++      re_set_registers (&pattern, &regs, 1, start, end);
++
++      /* We don't care if this succeeds or not (it won't).  We only
++	 care if a double free happens below.  */
++      re_search (&pattern, input, strlen (input),
++		 0, strlen (input), &regs);
++
++      /* The test fails if one of these frees causes a double
++	 free.  */
++      free (regs.start);
++      free (regs.end);
++      set_no_fails ();
++    }
++
++  /* This loop tests the malloc case.  */
++  for (which_fails = 0; which_fails < 20; which_fails ++)
++    {
++      set_to_fail (which_fails);
++      re_set_registers (&pattern, &regs, 0, NULL, NULL);
++
++      re_search (&pattern, input, strlen (input),
++		 0, strlen (input), &regs);
++
++      free (regs.start);
++      free (regs.end);
++      set_no_fails ();
++    }
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit 31160cc7f173f33c93262ecb784e6ce9dc4f9f03
+Author: Thomas Daubney <Thomas.Daubney@arm.com>
+Date:   Tue Dec 15 17:07:05 2026 +0000
+
+    AArch64: Fix inconsistent tie rounding in AdvSIMD pow(r)f [BZ #35141]
+    
+    Rounding of tied values was inconsistent leading to output
+    inaccuracies. Fix the core calculation by making round to even the
+    consistent approach. Test added to confirm fix.
+    
+    Fixes issue #35141.
+    
+    The change had a broadly flat effect on throughput and latency
+    numbers when benchmarked on Neoverse V2 with GCC 16.1.
+    
+    Assisted-by: LLM
+    Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 720cb736e1df1ce40151596508220eec3a9753bb)
+
+diff --git a/NEWS b/NEWS
+index 162377058e..58fcf70f2a 100644
+--- a/NEWS
++++ b/NEWS
+@@ -110,6 +110,8 @@ The following bugs are resolved with this release:
+     bytes, exceeding MB_CUR_MAX==1
+   [35136] regex: double free after partial realloc failure in
+     re_copy_regs (CVE-2026-145112)
++  [35141] math: AArch64 AdvSIMD powf and powrf use inconsistent tie
++    rounding
+ 
+ Version 2.44
+ 
+diff --git a/SHARED-FILES b/SHARED-FILES
+index 8b0b031a1c..1811d1279a 100644
+--- a/SHARED-FILES
++++ b/SHARED-FILES
+@@ -786,9 +786,9 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/advsimd/v_log1pf_inline.h
+   # math/aarch64/advsimd/v_pow_inline.h, revision efde0c7
+   sysdeps/aarch64/fpu/advsimd/v_pow_inline.h
+-  # math/aarch64/advsimd/v_powf_inline.h, revision 5b06a16
++  # math/aarch64/advsimd/la/v_powf_inline.h, revision a628d9f
+   sysdeps/aarch64/fpu/advsimd/v_powf_inline.h
+-  # math/aarch64/advsimd/v_powrf_inline.h, revision 30da949
++  # math/aarch64/advsimd/la/v_powrf_inline.h, revision a628d9f
+   sysdeps/aarch64/fpu/advsimd/v_powrf_inline.h
+   # math/aarch64/advsimd/v_poly_f32.h, revision 0a6ab6d
+   sysdeps/aarch64/fpu/advsimd/poly_advsimd_f32.h
+diff --git a/math/auto-libm-test-in b/math/auto-libm-test-in
+index cd08fa5a2e..3eb5cf4c5e 100644
+--- a/math/auto-libm-test-in
++++ b/math/auto-libm-test-in
+@@ -8463,6 +8463,9 @@ pow -0x1.7ac7cp+5 23
+ # BZ #33411 and BZ #33563.
+ pow 0x1p+16384 1.0
+ 
++# BZ #35141
++pow 2 0x1p-6
++
+ pown 0 0
+ pown 0 -0
+ pown -0 0
+@@ -9147,6 +9150,9 @@ powr 0xd.73035p-4 -0x1.47bb8p+8
+ powr 0x1.059c76p+0 0x1.ff80bep+11
+ powr 0x1.7ac7cp+5 23
+ 
++# BZ #35141
++powr 2 0x1p-6
++
+ rootn 0 1
+ rootn 0 2
+ rootn 0 3
+diff --git a/math/auto-libm-test-out-pow b/math/auto-libm-test-out-pow
+index 3e4ddac65b..d102dff060 100644
+--- a/math/auto-libm-test-out-pow
++++ b/math/auto-libm-test-out-pow
+@@ -44290,3 +44290,28 @@ pow 0x1p+16384 1.0
+ = pow tonearest ibm128 0xf.ffffffffffffbffffffffffffcp+1020 0x1p+0 : 0xf.ffffffffffffbffffffffffffcp+1020 : inexact-ok
+ = pow towardzero ibm128 0xf.ffffffffffffbffffffffffffcp+1020 0x1p+0 : 0xf.ffffffffffffbffffffffffffcp+1020 : inexact-ok
+ = pow upward ibm128 0xf.ffffffffffffbffffffffffffcp+1020 0x1p+0 : 0xf.ffffffffffffbffffffffffffcp+1020 : inexact-ok
++pow 2 0x1p-6
++= pow downward binary32 0x2p+0 0x4p-8 : 0x1.02c9a2p+0 : inexact-ok
++= pow tonearest binary32 0x2p+0 0x4p-8 : 0x1.02c9a4p+0 : inexact-ok
++= pow towardzero binary32 0x2p+0 0x4p-8 : 0x1.02c9a2p+0 : inexact-ok
++= pow upward binary32 0x2p+0 0x4p-8 : 0x1.02c9a4p+0 : inexact-ok
++= pow downward binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e77806p+0 : inexact-ok
++= pow tonearest binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e778061p+0 : inexact-ok
++= pow towardzero binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e77806p+0 : inexact-ok
++= pow upward binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e778061p+0 : inexact-ok
++= pow downward intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= pow tonearest intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= pow towardzero intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= pow upward intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee8p+0 : inexact-ok
++= pow downward m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= pow tonearest m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= pow towardzero m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= pow upward m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee8p+0 : inexact-ok
++= pow downward binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a29p+0 : inexact-ok
++= pow tonearest binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a2ap+0 : inexact-ok
++= pow towardzero binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a29p+0 : inexact-ok
++= pow upward binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a2ap+0 : inexact-ok
++= pow downward ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
++= pow tonearest ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
++= pow towardzero ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
++= pow upward ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a8p+0 : inexact-ok
+diff --git a/math/auto-libm-test-out-powr b/math/auto-libm-test-out-powr
+index e0112aa05b..8024b4e1ef 100644
+--- a/math/auto-libm-test-out-powr
++++ b/math/auto-libm-test-out-powr
+@@ -17773,3 +17773,28 @@ powr 0x1.7ac7cp+5 23
+ = powr tonearest ibm128 0x2.f58f8p+4 0x1.7p+4 : 0xf.fffff29cf02eeec4a7cde7b5a4p+124 : inexact-ok
+ = powr towardzero ibm128 0x2.f58f8p+4 0x1.7p+4 : 0xf.fffff29cf02eeec4a7cde7b5ap+124 : inexact-ok
+ = powr upward ibm128 0x2.f58f8p+4 0x1.7p+4 : 0xf.fffff29cf02eeec4a7cde7b5a4p+124 : inexact-ok
++powr 2 0x1p-6
++= powr downward binary32 0x2p+0 0x4p-8 : 0x1.02c9a2p+0 : inexact-ok
++= powr tonearest binary32 0x2p+0 0x4p-8 : 0x1.02c9a4p+0 : inexact-ok
++= powr towardzero binary32 0x2p+0 0x4p-8 : 0x1.02c9a2p+0 : inexact-ok
++= powr upward binary32 0x2p+0 0x4p-8 : 0x1.02c9a4p+0 : inexact-ok
++= powr downward binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e77806p+0 : inexact-ok
++= powr tonearest binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e778061p+0 : inexact-ok
++= powr towardzero binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e77806p+0 : inexact-ok
++= powr upward binary64 0x2p+0 0x4p-8 : 0x1.02c9a3e778061p+0 : inexact-ok
++= powr downward intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= powr tonearest intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= powr towardzero intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= powr upward intel96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee8p+0 : inexact-ok
++= powr downward m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= powr tonearest m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= powr towardzero m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6p+0 : inexact-ok
++= powr upward m68k96 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee8p+0 : inexact-ok
++= powr downward binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a29p+0 : inexact-ok
++= powr tonearest binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a2ap+0 : inexact-ok
++= powr towardzero binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a29p+0 : inexact-ok
++= powr upward binary128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a2ap+0 : inexact-ok
++= powr downward ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
++= powr tonearest ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
++= powr towardzero ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
++= powr upward ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a8p+0 : inexact-ok
+diff --git a/sysdeps/aarch64/fpu/advsimd/v_powf_inline.h b/sysdeps/aarch64/fpu/advsimd/v_powf_inline.h
+index f4c86bf403..6291c4da5d 100644
+--- a/sysdeps/aarch64/fpu/advsimd/v_powf_inline.h
++++ b/sysdeps/aarch64/fpu/advsimd/v_powf_inline.h
+@@ -26,7 +26,7 @@ exp2_core_with_sbias (const struct data *d, float64x2_t ylogx,
+ {
+   /* N*x = k + r with r in [-1/2, 1/2].  */
+   float64x2_t kd = vrndnq_f64 (ylogx);
+-  int64x2_t ki = vcvtaq_s64_f64 (ylogx);
++  int64x2_t ki = vcvtnq_s64_f64 (ylogx);
+   float64x2_t r = vsubq_f64 (ylogx, kd);
+ 
+   /* exp2(x) = 2^(k/N) * 2^r ~= s * (C0*r^3 + C1*r^2 + C2*r + 1).  */
+diff --git a/sysdeps/aarch64/fpu/advsimd/v_powrf_inline.h b/sysdeps/aarch64/fpu/advsimd/v_powrf_inline.h
+index ea87a2b85b..85e722e316 100644
+--- a/sysdeps/aarch64/fpu/advsimd/v_powrf_inline.h
++++ b/sysdeps/aarch64/fpu/advsimd/v_powrf_inline.h
+@@ -159,7 +159,7 @@ exp2_core (const struct data *d, float64x2_t ylogx)
+ {
+   /* N*x = k + r with r in [-1/2, 1/2].  */
+   float64x2_t kd = vrndnq_f64 (ylogx);
+-  int64x2_t ki = vcvtaq_s64_f64 (ylogx);
++  int64x2_t ki = vcvtnq_s64_f64 (ylogx);
+   float64x2_t r = vsubq_f64 (ylogx, kd);
+ 
+   /* exp2(x) = 2^(k/N) * 2^r ~= s * (C0*r^3 + C1*r^2 + C2*r + 1).  */
+
+commit b29d2e0bb8cc9f40ba1d025b6174ab3412b42c05
+Author: Thomas Daubney <Thomas.Daubney@arm.com>
+Date:   Tue Dec 15 17:10:36 2026 +0000
+
+    AArch64: Fix inconsistent tie rounding in AdvSIMD pow(r) [BZ #35142]
+    
+    Rounding of tied values was inconsistent leading to output
+    inaccuracies. Fix the core calculation by making round away from zero
+    the consistent approach. This was chosen to match the scalar fallback
+    behaviour. Test added to catch this issue.
+    
+    Part of the fix requires reordering the operations in the scalar
+    exponential polynomial calculation to match the order of operations in
+    the equivalent vector calculation.
+    
+    Fixes issue #35142.
+    
+    On Neoverse V2 with GCC 16.1 there is a slight performance uplift in
+    the scalar exponential fallback code path of around 2% for throughput
+    and 1% for latency. For all other code paths the numbers are broadly
+    flat.
+    
+    Assisted-by: LLM
+    Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 75522c496dda9e08de2ef62bc8a551cbe6fcca52)
+
+diff --git a/NEWS b/NEWS
+index 58fcf70f2a..85358a931b 100644
+--- a/NEWS
++++ b/NEWS
+@@ -112,6 +112,8 @@ The following bugs are resolved with this release:
+     re_copy_regs (CVE-2026-145112)
+   [35141] math: AArch64 AdvSIMD powf and powrf use inconsistent tie
+     rounding
++  [35142] math: AArch64 AdvSIMD pow and powr use inconsistent tie
++    rounding
+ 
+ Version 2.44
+ 
+diff --git a/SHARED-FILES b/SHARED-FILES
+index 1811d1279a..958572e597 100644
+--- a/SHARED-FILES
++++ b/SHARED-FILES
+@@ -728,7 +728,7 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/advsimd/log2p1f.c
+   # math/aarch64/advsimd/logf.c, revision 1b15b12
+   sysdeps/aarch64/fpu/advsimd/logf.c
+-  # math/aarch64/advsimd/finite_pow.h, revision 30da949
++  # math/aarch64/advsimd/la/finite_pow.h, revision 38aede5
+   sysdeps/aarch64/fpu/advsimd/finite_pow.h
+   # math/pow_common.h, revision 30da949
+   sysdeps/aarch64/fpu/pow_common.h
+@@ -784,7 +784,7 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/advsimd/v_log1p_inline.h
+   # math/aarch64/advsimd/v_log1pf_inline.h, revision 0a6ab6d
+   sysdeps/aarch64/fpu/advsimd/v_log1pf_inline.h
+-  # math/aarch64/advsimd/v_pow_inline.h, revision efde0c7
++  # math/aarch64/advsimd/la/v_pow_inline.h, revision 38aede5
+   sysdeps/aarch64/fpu/advsimd/v_pow_inline.h
+   # math/aarch64/advsimd/la/v_powf_inline.h, revision a628d9f
+   sysdeps/aarch64/fpu/advsimd/v_powf_inline.h
+diff --git a/math/auto-libm-test-in b/math/auto-libm-test-in
+index 3eb5cf4c5e..2b0cc09614 100644
+--- a/math/auto-libm-test-in
++++ b/math/auto-libm-test-in
+@@ -8466,6 +8466,9 @@ pow 0x1p+16384 1.0
+ # BZ #35141
+ pow 2 0x1p-6
+ 
++# BZ #35142
++pow 2 0x1p-9
++
+ pown 0 0
+ pown 0 -0
+ pown -0 0
+@@ -9153,6 +9156,9 @@ powr 0x1.7ac7cp+5 23
+ # BZ #35141
+ powr 2 0x1p-6
+ 
++# BZ #35142
++powr 2 0x1p-9
++
+ rootn 0 1
+ rootn 0 2
+ rootn 0 3
+diff --git a/math/auto-libm-test-out-pow b/math/auto-libm-test-out-pow
+index d102dff060..3fc60f24bf 100644
+--- a/math/auto-libm-test-out-pow
++++ b/math/auto-libm-test-out-pow
+@@ -44315,3 +44315,28 @@ pow 2 0x1p-6
+ = pow tonearest ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
+ = pow towardzero ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
+ = pow upward ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a8p+0 : inexact-ok
++pow 2 0x1p-9
++= pow downward binary32 0x2p+0 0x8p-12 : 0x1.0058c8p+0 : inexact-ok
++= pow tonearest binary32 0x2p+0 0x8p-12 : 0x1.0058c8p+0 : inexact-ok
++= pow towardzero binary32 0x2p+0 0x8p-12 : 0x1.0058c8p+0 : inexact-ok
++= pow upward binary32 0x2p+0 0x8p-12 : 0x1.0058cap+0 : inexact-ok
++= pow downward binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c09p+0 : inexact-ok
++= pow tonearest binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c0ap+0 : inexact-ok
++= pow towardzero binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c09p+0 : inexact-ok
++= pow upward binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c0ap+0 : inexact-ok
++= pow downward intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= pow tonearest intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= pow towardzero intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= pow upward intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= pow downward m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= pow tonearest m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= pow towardzero m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= pow upward m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= pow downward binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf2fp+0 : inexact-ok
++= pow tonearest binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf2fp+0 : inexact-ok
++= pow towardzero binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf2fp+0 : inexact-ok
++= pow upward binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf3p+0 : inexact-ok
++= pow downward ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cfp+0 : inexact-ok
++= pow tonearest ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cfp+0 : inexact-ok
++= pow towardzero ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cfp+0 : inexact-ok
++= pow upward ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf8p+0 : inexact-ok
+diff --git a/math/auto-libm-test-out-powr b/math/auto-libm-test-out-powr
+index 8024b4e1ef..2dc61cc703 100644
+--- a/math/auto-libm-test-out-powr
++++ b/math/auto-libm-test-out-powr
+@@ -17798,3 +17798,28 @@ powr 2 0x1p-6
+ = powr tonearest ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
+ = powr towardzero ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7ap+0 : inexact-ok
+ = powr upward ibm128 0x2p+0 0x4p-8 : 0x1.02c9a3e778060ee6f7caca4f7a8p+0 : inexact-ok
++powr 2 0x1p-9
++= powr downward binary32 0x2p+0 0x8p-12 : 0x1.0058c8p+0 : inexact-ok
++= powr tonearest binary32 0x2p+0 0x8p-12 : 0x1.0058c8p+0 : inexact-ok
++= powr towardzero binary32 0x2p+0 0x8p-12 : 0x1.0058c8p+0 : inexact-ok
++= powr upward binary32 0x2p+0 0x8p-12 : 0x1.0058cap+0 : inexact-ok
++= powr downward binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c09p+0 : inexact-ok
++= powr tonearest binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c0ap+0 : inexact-ok
++= powr towardzero binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c09p+0 : inexact-ok
++= powr upward binary64 0x2p+0 0x8p-12 : 0x1.0058c86da1c0ap+0 : inexact-ok
++= powr downward intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= powr tonearest intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= powr towardzero intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= powr upward intel96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= powr downward m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= powr tonearest m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= powr towardzero m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09eap+0 : inexact-ok
++= powr upward m68k96 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea2p+0 : inexact-ok
++= powr downward binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf2fp+0 : inexact-ok
++= powr tonearest binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf2fp+0 : inexact-ok
++= powr towardzero binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf2fp+0 : inexact-ok
++= powr upward binary128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf3p+0 : inexact-ok
++= powr downward ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cfp+0 : inexact-ok
++= powr tonearest ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cfp+0 : inexact-ok
++= powr towardzero ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cfp+0 : inexact-ok
++= powr upward ibm128 0x2p+0 0x8p-12 : 0x1.0058c86da1c09ea1ff19d294cf8p+0 : inexact-ok
+diff --git a/sysdeps/aarch64/fpu/advsimd/finite_pow.h b/sysdeps/aarch64/fpu/advsimd/finite_pow.h
+index a9a9b38282..4810d2df71 100644
+--- a/sysdeps/aarch64/fpu/advsimd/finite_pow.h
++++ b/sysdeps/aarch64/fpu/advsimd/finite_pow.h
+@@ -164,7 +164,7 @@ exp_inline (double x, double xtail, uint32_t sign_bias)
+   /* exp(x) = 2^(k/N) * exp(r) ~= scale + scale * (exp(r) - 1).  */
+   /* Evaluation is optimized assuming superscalar pipelined execution.  */
+   double r2 = r * r;
+-  double tmp = r + r2 * Cs[0] + r * r2 * (Cs[1] + r * Cs[2]);
++  double tmp = ((Cs[1] + r * Cs[2]) * r + Cs[0]) * r2 + r;
+   if (__glibc_unlikely (abstop == 0))
+     return special_case (tmp, sbits, ki);
+   double scale = asdouble (sbits);
+diff --git a/sysdeps/aarch64/fpu/advsimd/v_pow_inline.h b/sysdeps/aarch64/fpu/advsimd/v_pow_inline.h
+index 5020fda843..7680e78877 100644
+--- a/sysdeps/aarch64/fpu/advsimd/v_pow_inline.h
++++ b/sysdeps/aarch64/fpu/advsimd/v_pow_inline.h
+@@ -149,7 +149,7 @@ v_exp_inline (float64x2_t x, float64x2_t neg_xtail, const struct data *d)
+   /* z - kd is in [-1, 1] in non-nearest rounding modes.  */
+   float64x2_t exp_consts = vld1q_f64 (&d->inv_ln2_n);
+   float64x2_t z = vmulq_laneq_f64 (x, exp_consts, 0);
+-  float64x2_t kd = vrndnq_f64 (z);
++  float64x2_t kd = vrndaq_f64 (z);
+   uint64x2_t ki = vreinterpretq_u64_s64 (vcvtaq_s64_f64 (z));
+   float64x2_t ln2_n = vld1q_f64 (&d->ln2_lo_n);
+   float64x2_t r = vfmsq_laneq_f64 (x, kd, ln2_n, 1);
+
+commit 833a517996db13add7d066a5dae4cd33b567f029
+Author: Yuvraj Opawat <opawatyuvraj@gmail.com>
+Date:   Tue Nov 10 19:04:28 2026 +0530
+
+    posix: Fix check_matching return value on allocation failure (bug 34949)
+    
+    check_matching returns the match position as an Idx; its documented
+    protocol is -1 for no match and -2 for an internal error.  However,
+    if the pattern contains a backreference (dfa->nbackref > 0) and an
+    allocation failure occurs in check_subexp_matching_top or
+    transit_state_bkref in the initialization block of check_matching,
+    the raw reg_errcode_t value (REG_ESPACE = 12) is returned instead of
+    -2.
+    
+    re_search_internal only guards against -2, so 12 passes the check and
+    is treated as a real match position: mctx.state_log[12] is read from
+    a slot that was never written (state_log is allocated with re_malloc
+    and filled only up to the highest index actually visited), and the
+    resulting NULL or uninitialized state pointer is dereferenced in
+    check_halt_state_context, causing a segmentation fault under memory
+    allocation failure.  This is reproducible, for example, with the
+    pattern "\(a\)*\1" and an interposed malloc made to fail at the
+    allocation of re_sub_match_top_t in match_ctx_add_subtop.
+    
+    Replace the two "return err;" statements with "return -2;", matching
+    every other error path in check_matching and restoring the documented
+    return protocol.
+    
+    Add bug-regex40 which forks a child for each of the first 64
+    allocations performed by regexec on the backreference pattern
+    "\(a\)*\1" with an empty subject string, makes exactly that
+    allocation fail via an in-process malloc/calloc/realloc interposer
+    (no LD_PRELOAD), and verifies that every child exits normally instead
+    of crashing and that the injected failures are actually exercised
+    (regexec surfaces allocation failures as REG_NOMATCH through its
+    return value).
+    
+    Checked on x86_64-linux-gnu.
+    
+    Signed-off-by: Yuvraj Opawat <opawatyuvraj@gmail.com>
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    (cherry picked from commit e60a3aa4dc7ca30ce621e2898a2eb16630405419)
+
+diff --git a/NEWS b/NEWS
+index 85358a931b..93078ba4e2 100644
+--- a/NEWS
++++ b/NEWS
+@@ -93,6 +93,9 @@ The following bugs are resolved with this release:
+   [34940] math: Bug in SVE log1pf special case
+   [34946] math: AArch64: libmvec archive member collisions break
+     incremental builds
++  [34949] regex: check_matching() returns reg_errcode_t as a match
++    position on allocation failure with backreference patterns, causing
++    NULL/uninitialized deref in check_halt_state_context (SIGSEGV)
+   [34966] dynamic-link: Static dlopen fail in elf/tst-ptrguard-static-
+     dlopen
+   [34989] stdio: stdio: Wide scanf %s and %[ write an extra null byte
+diff --git a/posix/Makefile b/posix/Makefile
+index d31bcabf5a..8c98512fcf 100644
+--- a/posix/Makefile
++++ b/posix/Makefile
+@@ -243,6 +243,7 @@ tests := \
+   bug-regex37 \
+   bug-regex38 \
+   bug-regex39 \
++  bug-regex40 \
+   regexbug1 \
+   runptests \
+   runtests \
+diff --git a/posix/bug-regex40.c b/posix/bug-regex40.c
+new file mode 100644
+index 0000000000..a748091534
+--- /dev/null
++++ b/posix/bug-regex40.c
+@@ -0,0 +1,161 @@
++/* Test that allocation failures during regexec are reported cleanly
++   with a backreference pattern (BZ #34949).
++   Copyright The GNU Toolchain Authors.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++/* With a backreference in the pattern, check_matching returned the
++   REG_ESPACE error code instead of -2 when an allocation failed in its
++   initialization block, and re_search_internal used it as a match
++   position.  This test runs regexec once for each allocation it
++   performs, failing that allocation, in a subprocess so that a crash
++   is reported as a test failure.  The subject is empty, so the group
++   is never closed and the injected failures stay in the initialization
++   block of check_matching.  */
++
++#include <errno.h>
++#include <regex.h>
++#include <stdbool.h>
++#include <stdio.h>
++#include <support/check.h>
++#include <support/namespace.h>
++#include <support/support.h>
++
++/* Data structure allocated via MAP_SHARED, so that writes from the
++   subprocess are visible.  */
++struct shared_data
++{
++  /* Number of tracked allocations performed so far.  */
++  volatile unsigned int allocation_count;
++
++  /* If this number is reached, one allocation fails.  */
++  volatile unsigned int failing_allocation;
++};
++
++/* Allocation count in shared mapping.  */
++static struct shared_data *shared;
++
++/* Returns true if a failure should be injected for this allocation.  */
++static bool
++fail_this_allocation (void)
++{
++  if (shared != NULL)
++    {
++      unsigned int count = shared->allocation_count;
++      shared->allocation_count = count + 1;
++      return count == shared->failing_allocation;
++    }
++  else
++    return false;
++}
++
++/* Failure-injecting wrappers for allocation functions used by glibc.  */
++
++void *
++malloc (size_t size)
++{
++  if (fail_this_allocation ())
++    {
++      errno = ENOMEM;
++      return NULL;
++    }
++  extern __typeof (malloc) __libc_malloc;
++  return __libc_malloc (size);
++}
++
++void *
++calloc (size_t a, size_t b)
++{
++  if (fail_this_allocation ())
++    {
++      errno = ENOMEM;
++      return NULL;
++    }
++  extern __typeof (calloc) __libc_calloc;
++  return __libc_calloc (a, b);
++}
++
++void *
++realloc (void *ptr, size_t size)
++{
++  if (fail_this_allocation ())
++    {
++      errno = ENOMEM;
++      return NULL;
++    }
++  extern __typeof (realloc) __libc_realloc;
++  return __libc_realloc (ptr, size);
++}
++
++static regex_t preg;
++
++/* No-op subprocess to verify that support_isolate_in_subprocess does
++   not perform any heap allocations.  */
++static void
++no_op (void *ignored)
++{
++}
++
++/* Run regexec in a subprocess.  The pattern does not match the empty
++   subject, and regexec also reports an allocation failure as
++   REG_NOMATCH.  */
++static void
++test_in_subprocess (void *ignored)
++{
++  TEST_COMPARE (regexec (&preg, "", 0, NULL, 0), REG_NOMATCH);
++}
++
++static int
++do_test (void)
++{
++  TEST_COMPARE (regcomp (&preg, "\\(a\\)*\\1", 0), 0);
++
++  shared = support_shared_allocate (sizeof (*shared));
++
++  /* Disable fault injection.  */
++  shared->failing_allocation = ~0U;
++
++  support_isolate_in_subprocess (no_op, NULL);
++  TEST_COMPARE (shared->allocation_count, 0);
++
++  shared->allocation_count = 0;
++  support_isolate_in_subprocess (test_in_subprocess, NULL);
++
++  /* The number of allocations in the successful case, plus some
++     slack.  Once the number of expected allocations is exceeded,
++     injecting further failures does not make a difference.  */
++  unsigned int maximum_allocation_count = shared->allocation_count;
++  printf ("info: regexec performs %u allocations\n",
++	  maximum_allocation_count);
++  TEST_VERIFY (maximum_allocation_count > 0);
++  maximum_allocation_count += 10;
++
++  for (unsigned int inject_at = 0; inject_at <= maximum_allocation_count;
++       ++inject_at)
++    {
++      shared->allocation_count = 0;
++      shared->failing_allocation = inject_at;
++      support_isolate_in_subprocess (test_in_subprocess, NULL);
++    }
++
++  support_shared_free (shared);
++  shared = NULL;
++  regfree (&preg);
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+diff --git a/posix/regexec.c b/posix/regexec.c
+index af71fb88ca..50063ac48f 100644
+--- a/posix/regexec.c
++++ b/posix/regexec.c
+@@ -1077,13 +1077,13 @@ check_matching (re_match_context_t *mctx, bool fl_longest_match,
+ 	  at_init_state = false;
+ 	  err = check_subexp_matching_top (mctx, &cur_state->nodes, 0);
+ 	  if (__glibc_unlikely (err != REG_NOERROR))
+-	    return err;
++	    return -2;
+ 
+ 	  if (cur_state->has_backref)
+ 	    {
+ 	      err = transit_state_bkref (mctx, &cur_state->nodes);
+ 	      if (__glibc_unlikely (err != REG_NOERROR))
+-		return err;
++		return -2;
+ 	    }
+ 	}
+     }
+
+commit 7635c22155ae55d2a8c0583fafb31e35b314a667
+Author: Florian Weimer <fweimer@redhat.com>
+Date:   Mon Dec 14 16:19:37 2026 +0100
+
+    resolv: Context leak and assert after res_nsend with RES_NOAAAA (bug 35149)
+    
+    Fixes commit f282cdbe7f436c75864e5640a409a10485e9abb2 ("resolv:
+    Implement no-aaaa stub resolver option").
+    
+    Reviewed-by: Adhemerval Zanella  adhemerval.zanella@linaro.org
+    (cherry picked from commit 10e53d4be6a8b73cc82653d69b005f6cdb9538ed)
+
+diff --git a/NEWS b/NEWS
+index 93078ba4e2..2ed1d3bf15 100644
+--- a/NEWS
++++ b/NEWS
+@@ -117,6 +117,7 @@ The following bugs are resolved with this release:
+     rounding
+   [35142] math: AArch64 AdvSIMD pow and powr use inconsistent tie
+     rounding
++  [35149] network: Reachable assert after res_nsend in RES_NOAAAA mode
+ 
+ Version 2.44
+ 
+diff --git a/resolv/res_send.c b/resolv/res_send.c
+index cf27fa7ad6..4e39ac9d47 100644
+--- a/resolv/res_send.c
++++ b/resolv/res_send.c
+@@ -440,11 +440,9 @@ context_send_common (struct resolv_context *ctx,
+     }
+ 
+   int result;
+-  if (__res_handle_no_aaaa (ctx, buf, buflen, ans, anssiz, &result))
+-    return result;
+-
+-  result = __res_context_send (ctx, buf, buflen, NULL, 0, ans, anssiz,
+-			       NULL, NULL, NULL, NULL, NULL);
++  if (!__res_handle_no_aaaa (ctx, buf, buflen, ans, anssiz, &result))
++    result = __res_context_send (ctx, buf, buflen, NULL, 0, ans, anssiz,
++				 NULL, NULL, NULL, NULL, NULL);
+   __resolv_context_put (ctx);
+   return result;
+ }
+diff --git a/resolv/tst-resolv-noaaaa.c b/resolv/tst-resolv-noaaaa.c
+index c16e47cea0..edf7d405fa 100644
+--- a/resolv/tst-resolv-noaaaa.c
++++ b/resolv/tst-resolv-noaaaa.c
+@@ -167,7 +167,22 @@ libresolv_query (unsigned int mode, const char *qname, uint16_t qtype,
+                                 NULL, 0, NULL, querybuf, sizeof (querybuf));
+         TEST_VERIFY_EXIT (ret > 0);
+         errno = saved_errno;
+-        return res_nsend (&_res, querybuf, ret, buf, buflen);
++        ret = res_nsend (&_res, querybuf, ret, buf, buflen);
++
++        /* Second resolver operation which tries to install an
++           override context.  Tests bug 35149.  */
++        unsigned int saved_queries = queries;
++        saved_errno = errno;
++        int saved_herrno = h_errno;
++        queries = 0;
++        check_hostent ("post-res_nsend verification",
++                       gethostbyname ("an1.ns2.ar1.example"),
++                       "name: an1.ns2.ar1.example\n"
++                       "address: 192.0.2.1\n");
++        h_errno = saved_herrno;
++        queries = saved_queries;
++        errno = saved_errno;
++        return ret;
+       }
+     }
+   __builtin_unreachable ();
+
+commit 130a7a71ac164a3f1027acd4f0448eb77f903423
+Author: Florian Weimer <fweimer@redhat.com>
+Date:   Mon Dec 14 16:19:37 2026 +0100
+
+    CVE-2026-148716: resolv: Handle overlong server responses with RES_NOAAAA (bug 35140)
+    
+    Rework the response rewriting to take oversized responses (longer
+    than the caller-supplied buffer) into account.  Keep rewriting in
+    place, otherwise __res_handle_no_aaaa would have to provide the
+    full buffer-reallocating __res_context_send interface for the
+    benefit of the uses in nss_dns.
+    
+    Fixes commit f282cdbe7f436c75864e5640a409a10485e9abb2 ("resolv:
+    Implement no-aaaa stub resolver option").
+    
+    Reported-by: Ekalabya Ghosh
+    Reviewed-by: Adhemerval Zanella  adhemerval.zanella@linaro.org
+    (cherry picked from commit 6aa93817a5ed753f1cf00a082b68cab455786452)
+
+diff --git a/NEWS b/NEWS
+index 2ed1d3bf15..efbed8e1b8 100644
+--- a/NEWS
++++ b/NEWS
+@@ -113,6 +113,8 @@ The following bugs are resolved with this release:
+     bytes, exceeding MB_CUR_MAX==1
+   [35136] regex: double free after partial realloc failure in
+     re_copy_regs (CVE-2026-145112)
++  [35140] network: Potential buffer overread with crafted DNS response
++    and RES_NOAAAA (CVE-2026-148716)
+   [35141] math: AArch64 AdvSIMD powf and powrf use inconsistent tie
+     rounding
+   [35142] math: AArch64 AdvSIMD pow and powr use inconsistent tie
+diff --git a/resolv/Makefile b/resolv/Makefile
+index 28f6ba6c3b..411e1ce840 100644
+--- a/resolv/Makefile
++++ b/resolv/Makefile
+@@ -121,6 +121,7 @@ tests += \
+   tst-resolv-invalid-ptr \
+   tst-resolv-network \
+   tst-resolv-noaaaa \
++  tst-resolv-noaaaa-truncated \
+   tst-resolv-noaaaa-vc \
+   tst-resolv-nondecimal \
+   tst-resolv-res_init-failure \
+@@ -324,6 +325,8 @@ $(objpfx)tst-resolv-invalid-ptr: $(objpfx)libresolv.so \
+   $(shared-thread-library)
+ $(objpfx)tst-resolv-no-search: $(objpfx)libresolv.so $(shared-thread-library)
+ $(objpfx)tst-resolv-noaaaa: $(objpfx)libresolv.so $(shared-thread-library)
++$(objpfx)tst-resolv-noaaaa-truncated: $(objpfx)libresolv.so \
++  $(shared-thread-library)
+ $(objpfx)tst-resolv-noaaaa-vc: $(objpfx)libresolv.so $(shared-thread-library)
+ $(objpfx)tst-resolv-nondecimal: $(objpfx)libresolv.so $(shared-thread-library)
+ $(objpfx)tst-resolv-qtypes: $(objpfx)libresolv.so $(shared-thread-library)
+diff --git a/resolv/res-noaaaa.c b/resolv/res-noaaaa.c
+index a340e9f4a6..c1677f5000 100644
+--- a/resolv/res-noaaaa.c
++++ b/resolv/res-noaaaa.c
+@@ -16,6 +16,7 @@
+    License along with the GNU C Library; if not, see
+    <https://www.gnu.org/licenses/>.  */
+ 
++#include <assert.h>
+ #include <resolv.h>
+ #include <string.h>
+ #include <resolv-internal.h>
+@@ -102,42 +103,62 @@ __res_handle_no_aaaa (struct resolv_context *ctx,
+     p[3] = C_IN;
+   }
+ 
+-  /* Clear the output buffer, to avoid reading undefined data when
+-     rewriting the result from A to AAAA.  */
+-  memset (ans, 0, anssiz);
+-
+-  /* Always perform the message translation, independent of the error
+-     code.  */
++  /* Always perform the message translation, independent of the DNS
++     error code (rcode field).  */
+   ret = __res_context_send (ctx,
+                             start_of_query, end_of_query - start_of_query,
+                             NULL, 0, ans, anssiz,
+                             NULL, NULL, NULL, NULL, NULL);
+ 
+-  /* Patch in the AAAA question type if there is room and the A query
+-     type was received.  */
+-  after_question = ans + sizeof (HEADER);
+-  if (__ns_name_skip (&after_question, ans + anssiz) == 0
+-      && ans + anssiz - after_question >= 4
+-      && qtype_matches (after_question, T_A))
++  if (ret > 0)
+     {
+-      ((unsigned char *) after_question)[1] = T_AAAA;
++      /* __res_context_send performs transaction ID matching and reads
++         the DNS header, even in send_vc.  This means that there are
++         at least this many bytes.  */
++      assert (ret >= sizeof (HEADER));
++
++      /* Clamp oversized responses (particularly TCP) to the response
++         buffer size.  */
++      if (ret > anssiz)
++        ret = anssiz;
+ 
+       /* Create an aligned copy of the header.  Hide all data except
+-         the question from the response.  Put back the header.  There is
+-         no need to change the response code.  The zero answer count turns
++         the question from the response.  The zero answer count turns
+          a positive response with data into a no-data response.  */
+       memcpy (&replacement.header, ans, sizeof (replacement.header));
+       replacement.header.ancount = htons (0);
+       replacement.header.nscount = htons (0);
+       replacement.header.arcount = htons (0);
+-      memcpy (ans, &replacement.header, sizeof (replacement.header));
+ 
+-      /* Truncate the reply.  */
+-      if (ret <= 0)
+-        *result = ret;
++      /* Check if the buffer contains a QNAME and QTYPE.  The TCP path
++         in send_vc currently does not ensure this.  */
++      after_question = ans + sizeof (HEADER);
++      if (replacement.header.qdcount == htons (1)
++          && __ns_name_skip (&after_question, ans + ret) == 0
++          && ans + ret - after_question >= 4
++          && qtype_matches (after_question, T_A))
++        {
++          /* Patch in the AAAA question type if there is room and the A query
++             type was received.  */
++          ((unsigned char *) after_question)[1] = T_AAAA;
++          *result = after_question - ans + 4;
++        }
+       else
+-        *result = after_question - ans + 4;
++        {
++          /* Otherwise, mark the response as malformed.  */
++          replacement.header.qdcount = htons (0);
++          /* Preserve the original error code.  */
++          if (replacement.header.rcode == 0)
++            replacement.header.rcode = FORMERR;
++          *result = sizeof (HEADER);
++        }
++
++      /* Put back the modified header.  */
++      memcpy (ans, &replacement.header, sizeof (replacement.header));
+     }
++  else
++    /* Error case.  Let the caller handle it.  */
++    *result = ret;
+ 
+   return true;
+ }
+diff --git a/resolv/tst-resolv-noaaaa-truncated.c b/resolv/tst-resolv-noaaaa-truncated.c
+new file mode 100644
+index 0000000000..dcf0b25ca0
+--- /dev/null
++++ b/resolv/tst-resolv-noaaaa-truncated.c
+@@ -0,0 +1,207 @@
++/* Test the RES_NOAAAA resolver with a response that needs to be truncated.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <arpa/nameser.h>
++#include <netdb.h>
++#include <resolv.h>
++#include <stdbool.h>
++#include <stdio.h>
++#include <string.h>
++#include <support/check.h>
++#include <support/next_to_fault.h>
++#include <support/resolv_test.h>
++
++/* Used to keep track of the number of TCP queries.  */
++static volatile unsigned int queries;
++
++/* This is used to communicate the size of the generated packet from
++   the response call to the main test function.  */
++static volatile unsigned int packet_size;
++
++/* Can be used to override the RCODE in the response.  Default is success.  */
++static volatile int response_rcode;
++
++/* Stop response generation after the header.  */
++static volatile bool header_only;
++
++static void
++response (const struct resolv_response_context *ctx,
++          struct resolv_response_builder *b,
++          const char *qname, uint16_t qclass, uint16_t qtype)
++{
++  /* If not using TCP, just force its use.  This means that send_vc is
++     used internally, which performs less query matching therefore can
++     produce a response with a really small buffer.  */
++  if (!ctx->tcp)
++    {
++      struct resolv_response_flags flags = {.tc = true};
++      resolv_response_init (b, flags);
++      resolv_response_add_question (b, qname, qclass, qtype);
++      return;
++    }
++
++  /* AAAA queries are supposed to be disabled.  */
++  TEST_COMPARE (qtype, T_A);
++  TEST_COMPARE (qclass, C_IN);
++  TEST_COMPARE_STRING (qname, "example.com");
++  ++queries;
++
++  struct resolv_response_flags flags = { .rcode = response_rcode, };
++  resolv_response_init (b, flags);
++
++  if (!header_only)
++    {
++      /* Deliberate name mismatch, to exceed the client buffer size.  */
++      resolv_response_add_question (b, "longer-subdomain.example.com",
++                                    qclass, qtype);
++
++      resolv_response_section (b, ns_s_an);
++
++      resolv_response_open_record (b, qname, qclass, qtype, 60);
++      char ipv4[4] = {192, 0, 2, 1};
++      resolv_response_add_data (b, &ipv4, sizeof (ipv4));
++      resolv_response_close_record (b);
++    }
++
++  packet_size = resolv_response_length (b);
++}
++
++static void
++test_with_size (size_t answer_size, bool do_query)
++{
++  struct support_next_to_fault ntf
++    = support_next_to_fault_allocate (answer_size);
++  queries = 0;
++
++  int ret;
++  if (do_query)
++    {
++      printf ("info: testing with res_nquery, buffer size %zu\n", answer_size);
++      ret = res_nquery (&_res, "example.com", C_IN, T_A,
++                        (unsigned char *) ntf.buffer, ntf.length);
++    }
++  else
++    {
++      printf ("info: testing with res_nsend, buffer size %zu\n", answer_size);
++      unsigned char querybuf[512];
++      ret = res_nmkquery (&_res, QUERY, "example.com", C_IN, T_A,
++                          NULL, 0, NULL, querybuf, sizeof (querybuf));
++      TEST_VERIFY_EXIT (ret > 0);
++      ret = res_nsend (&_res, querybuf, ret,
++                       (unsigned char *) ntf.buffer, ntf.length);
++    }
++  TEST_COMPARE (queries, 1);
++  if (response_rcode == 0 || !do_query)
++    /* In the A case, we get back the size of the packet in the TCP
++       payload. */
++    TEST_COMPARE (ret, packet_size);
++  else
++    {
++      /* This is the SERVFAIL case.  */
++      TEST_COMPARE (ret, -1);
++      TEST_COMPARE (h_errno, TRY_AGAIN);
++    }
++
++  /* The AAAA case cannot perform proper rewriting because the
++     response is partial.  */
++  if (do_query)
++    {
++      h_errno = 0;
++      ret = res_nquery (&_res, "example.com", C_IN, T_AAAA,
++                        (unsigned char *) ntf.buffer, ntf.length);
++      /* res_nquery translates the FORMERR response.  */
++      TEST_COMPARE (ret, -1);
++      if (response_rcode == 0)
++        TEST_COMPARE (h_errno, NO_RECOVERY);
++      else
++        /* This is the SERVFAIL case.  */
++        TEST_COMPARE (h_errno, TRY_AGAIN);
++    }
++  else
++    {
++      unsigned char querybuf[512];
++      ret = res_nmkquery (&_res, QUERY, "example.com", C_IN, T_AAAA,
++                          NULL, 0, NULL, querybuf, sizeof (querybuf));
++      TEST_VERIFY_EXIT (ret > 0);
++      ret = res_nsend (&_res, querybuf, ret,
++                       (unsigned char *) ntf.buffer, ntf.length);
++      TEST_COMPARE (ret, sizeof (HEADER));
++    }
++
++  TEST_COMPARE (queries, 2);
++
++  /* Even though res_nquery returned -1, check the buffer contents as
++     in the res_nsend case.  The current implementation writes to the
++     buffer even if it returns -1 in this case.  */
++  {
++    /* Produce an aligned copy.  */
++    HEADER hdr;
++    memcpy (&hdr, ntf.buffer, sizeof (hdr));
++    TEST_COMPARE (hdr.rcode, response_rcode ?: FORMERR);
++    TEST_COMPARE (hdr.qdcount, htons (0));
++    TEST_COMPARE (hdr.ancount, htons (0));
++    TEST_COMPARE (hdr.nscount, htons (0));
++    TEST_COMPARE (hdr.arcount, htons (0));
++  }
++
++  support_next_to_fault_free (&ntf);
++}
++
++static int
++do_test (void)
++{
++  struct resolv_test *obj = resolv_test_start
++    ((struct resolv_redirect_config)
++     {
++       .response_callback = response
++     });
++
++  _res.options |= RES_NOAAAA;
++
++  printf ("info: UDP-then-TCP test\n");
++  for (int do_query = 0; do_query < 2; ++do_query)
++    /* This buffer is large enough to store the "example.com"
++       question, but not the overlong response.  */
++    test_with_size (32, do_query);
++
++  /* Force the use of TCP, so that send_vc is used directly.  This
++     way, we can use a smaller answer buffer.  Without TCP, send_dg
++     needs the full question section for query matching.  */
++  printf ("info: TCP test\n");
++  _res.options |= RES_USEVC;
++  for (int do_query = 0; do_query < 2; ++do_query)
++    /* The size range covers various cut-off points in the reply with
++       the long name.  */
++    for (int buffer_size = 28; buffer_size <= 45; ++buffer_size)
++      test_with_size (buffer_size, do_query);
++
++  printf ("info: test SERVFAIL response\n");
++  response_rcode = SERVFAIL;
++  for (int do_query = 0; do_query < 2; ++do_query)
++    test_with_size (32, do_query);
++
++  printf ("info: test SERVFAIL response (header only)\n");
++  header_only = true;
++  for (int do_query = 0; do_query < 2; ++do_query)
++    test_with_size (32, do_query);
++
++  resolv_test_end (obj);
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit cea36da5af2b359541efc2401dc256b8458af2ef
+Author: Frédéric Bérat <fberat@redhat.com>
+Date:   Mon Dec 14 14:41:04 2026 +0100
+
+    CVE-2026-146837: catgets: Restrict path traversal in catopen (bug 35137)
+    
+    catopen previously only rejected '/' in the locale name for AT_SECURE
+    binaries, and did not reject ".." or a codeset equal to ".." (expanded
+    by %c in NLSPATH).  This allowed LANG or a slash-prefixed LC_MESSAGES
+    locale to load message catalogs outside the configured directories.
+    
+    Unconditionally fall back to "C" when the locale string contains '/',
+    equals "..", or has a ".." codeset, and add tst-catopen-path-traversal.
+    
+    Checked on x86_64-linux-gnu.
+    
+    Signed-off-by: Frédéric Bérat <fberat@redhat.com>
+    Reviewed-by: Florian Weimer <fweimer@redhat.com>
+    (cherry picked from commit 11c1c2a94c5b5c22a028cfc98f4e8974f5305add)
+
+diff --git a/NEWS b/NEWS
+index efbed8e1b8..814225bbc5 100644
+--- a/NEWS
++++ b/NEWS
+@@ -113,6 +113,8 @@ The following bugs are resolved with this release:
+     bytes, exceeding MB_CUR_MAX==1
+   [35136] regex: double free after partial realloc failure in
+     re_copy_regs (CVE-2026-145112)
++  [35137] locale: catopen: Directory traversal via the LANG environment
++    variable (CVE-2026-146837)
+   [35140] network: Potential buffer overread with crafted DNS response
+     and RES_NOAAAA (CVE-2026-148716)
+   [35141] math: AArch64 AdvSIMD powf and powrf use inconsistent tie
+diff --git a/catgets/Makefile b/catgets/Makefile
+index 630273ac60..857fb13365 100644
+--- a/catgets/Makefile
++++ b/catgets/Makefile
+@@ -33,7 +33,10 @@ others		= gencat
+ install-bin	= gencat
+ extra-objs	= $(gencat-modules:=.o)
+ 
+-tests = tst-catgets
++tests = \
++  tst-catgets \
++  tst-catopen-path-traversal \
++  # tests
+ test-srcs = test-gencat
+ 
+ ifeq ($(run-built-tests),yes)
+@@ -118,6 +121,8 @@ $(objpfx)de/libc.cat: $(objpfx)de.msg $(objpfx)gencat $(gen-locales)
+ 	$(built-program-cmd-after-env) $@ $<; \
+ 	$(evaluate-test)
+ $(objpfx)tst-catgets.out: $(objpfx)de/libc.cat
++$(objpfx)tst-catopen-path-traversal.out: $(objpfx)de/libc.cat \
++					 $(objpfx)test2.cat
+ 
+ # Generate a non-simple input file.
+ $(objpfx)de.msg: xopen-msg.awk $(..)po/de.po
+diff --git a/catgets/catgets.c b/catgets/catgets.c
+index 9f22d0b105..5c4b38a0a1 100644
+--- a/catgets/catgets.c
++++ b/catgets/catgets.c
+@@ -18,6 +18,7 @@
+ #include <errno.h>
+ #include <locale.h>
+ #include <nl_types.h>
++#include <stdbool.h>
+ #include <stdlib.h>
+ #include <string.h>
+ #include <unistd.h>
+@@ -26,6 +27,23 @@
+ #include "catgetsinfo.h"
+ 
+ 
++static bool
++valid_env_var (const char *env_var)
++{
++  if (env_var == NULL || *env_var == '\0'
++      || strchr (env_var, '/') != NULL || strcmp (env_var, "..") == 0)
++    return false;
++
++  /* Reject a codeset equal to "..", which %c in NLSPATH would otherwise
++     expand to a parent-directory component.  */
++  const char *codeset = strchr (env_var + 1, '.');
++  if (codeset != NULL && strcmp (codeset + 1, "..") == 0)
++    return false;
++
++  return true;
++}
++
++
+ /* Open the catalog and return a descriptor for the catalog.  */
+ nl_catd
+ catopen (const char *cat_name, int flag)
+@@ -44,8 +62,8 @@ catopen (const char *cat_name, int flag)
+ 	/* Use the LANG environment variable.  */
+ 	env_var = getenv ("LANG");
+ 
+-      if (env_var == NULL || *env_var == '\0'
+-	  || (__libc_enable_secure && strchr (env_var, '/') != NULL))
++      /* Do not allow accessing files outside the dedicated directories.  */
++      if (!valid_env_var (env_var))
+ 	env_var = "C";
+ 
+       nlspath = getenv ("NLSPATH");
+diff --git a/catgets/tst-catopen-path-traversal.c b/catgets/tst-catopen-path-traversal.c
+new file mode 100644
+index 0000000000..bba631f269
+--- /dev/null
++++ b/catgets/tst-catopen-path-traversal.c
+@@ -0,0 +1,153 @@
++/* Test that catopen rejects locale values with path traversal (bug 35137).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <locale.h>
++#include <nl_types.h>
++#include <stdlib.h>
++#include <support/check.h>
++#include <support/support.h>
++#include <support/temp_file.h>
++#include <support/xunistd.h>
++
++static void
++check_rejected (const char *nlspath, const char *lang, const char *cat_name,
++		int flag)
++{
++  TEST_COMPARE (setenv ("NLSPATH", nlspath, 1), 0);
++  if (lang != NULL)
++    TEST_COMPARE (setenv ("LANG", lang, 1), 0);
++
++  nl_catd cd = catopen (cat_name, flag);
++  TEST_VERIFY (cd == (nl_catd) -1);
++  if (cd != (nl_catd) -1)
++    TEST_COMPARE (catclose (cd), 0);
++}
++
++static int
++do_test (void)
++{
++  char *objpfx = xasprintf ("%s/catgets", support_objdir_root);
++  char *nlspath_L = xasprintf ("%s/%%L/%%N.cat", objpfx);
++  char *nlspath_l = xasprintf ("%s/%%l/%%N.cat", objpfx);
++  char *nlspath_de_L = xasprintf ("%s/de/%%L/%%N.cat", objpfx);
++  char *nlspath_de_c = xasprintf ("%s/de/%%c/%%N.cat", objpfx);
++  char *abs_de = xasprintf ("%s/de", objpfx);
++  char *test2_cat = xasprintf ("%s/test2.cat", objpfx);
++
++  /* Verify that a legitimate LANG value loads the expected catalog.  */
++  TEST_COMPARE (setenv ("NLSPATH", nlspath_L, 1), 0);
++  TEST_COMPARE (setenv ("LANG", "de", 1), 0);
++  nl_catd cd = catopen ("libc", 0);
++  TEST_VERIFY_EXIT (cd != (nl_catd) -1);
++  TEST_COMPARE (catclose (cd), 0);
++
++  /* A bare ".." in LANG must be rejected.  Without the fix this resolves
++     to <objpfx>/de/../test2.cat, which is an existing catalog.  */
++  check_rejected (nlspath_de_L, "..", "test2", 0);
++
++  /* A relative path leaving and re-entering the catalog directory must
++     be rejected.  Without the fix this resolves to
++     <objpfx>/de/../de/libc.cat.  */
++  check_rejected (nlspath_de_L, "../de", "libc", 0);
++
++  /* Multiple levels of directory traversal must be rejected.  Without
++     the fix this resolves to <objpfx>/de/../../catgets/de/libc.cat.  */
++  check_rejected (nlspath_de_L, "../../catgets/de", "libc", 0);
++
++  /* A path containing "/.." must be rejected.  Without the fix this
++     resolves to <objpfx>/de/../test2.cat.  */
++  check_rejected (nlspath_L, "de/..", "test2", 0);
++
++  /* Any path separator in LANG must be rejected even without "..".
++     Without the fix this resolves to <objpfx>/./de/libc.cat.  */
++  check_rejected (nlspath_L, "./de", "libc", 0);
++
++  /* An absolute path in LANG must be rejected when NLSPATH starts with %L.
++     Without the fix this resolves to <objpfx>/de/libc.cat.  */
++  check_rejected ("%L/%N.cat", abs_de, "libc", 0);
++
++  /* A codeset equal to ".." must also be rejected so %c cannot traverse
++     into the parent directory.  Without the fix this resolves to
++     <objpfx>/de/../test2.cat.  */
++  check_rejected (nlspath_de_c, "de...", "test2", 0);
++  check_rejected (nlspath_de_c, "....", "test2", 0);
++
++  /* Verify that rejected LANG values fall back to the "C" locale rather
++     than using the untrusted value.  */
++  char *tmpdir = support_create_temp_directory ("tst-catopen-path-traversal-");
++  char *cdir = xasprintf ("%s/C", tmpdir);
++  xmkdir (cdir, 0777);
++  add_temp_file (cdir);
++  char *ccat = xasprintf ("%s/test2.cat", cdir);
++  xsymlink (test2_cat, ccat);
++  add_temp_file (ccat);
++  char *nlspath_tmp = xasprintf ("%s/%%L/%%N.cat", tmpdir);
++
++  static const char *const bad_langs[] = { "..", "../de", "de..." };
++  for (size_t i = 0; i < sizeof (bad_langs) / sizeof (bad_langs[0]); ++i)
++    {
++      TEST_COMPARE (setenv ("NLSPATH", nlspath_tmp, 1), 0);
++      TEST_COMPARE (setenv ("LANG", bad_langs[i], 1), 0);
++      cd = catopen ("test2", 0);
++      TEST_VERIFY (cd != (nl_catd) -1);
++      if (cd != (nl_catd) -1)
++	{
++	  TEST_COMPARE_STRING (catgets (cd, 42, 1, "fallback"),
++			       "Explicitly assigned #2");
++	  TEST_COMPARE (catclose (cd), 0);
++	}
++    }
++
++  free (nlspath_tmp);
++  free (ccat);
++  free (cdir);
++  free (tmpdir);
++
++  /* Verify NL_CAT_LOCALE continues to work with a valid locale, and
++     rejects a slash-prefixed locale name returned by setlocale.  */
++  xsetlocale (LC_MESSAGES, "de_DE.ISO-8859-1");
++  TEST_COMPARE (setenv ("NLSPATH", nlspath_l, 1), 0);
++  cd = catopen ("libc", NL_CAT_LOCALE);
++  TEST_VERIFY_EXIT (cd != (nl_catd) -1);
++  TEST_COMPARE (catclose (cd), 0);
++
++  /* With LOCPATH set (as under "make check"), directory-based locale
++     lookup must accept a leading '/'; without LOCPATH it may fail if
++     only locale-archive is installed.  */
++  if (getenv ("LOCPATH") != NULL)
++    {
++      xsetlocale (LC_MESSAGES, "/de_DE.ISO-8859-1");
++      check_rejected (nlspath_l, NULL, "libc", NL_CAT_LOCALE);
++    }
++  else if (setlocale (LC_MESSAGES, "/de_DE.ISO-8859-1") != NULL)
++    check_rejected (nlspath_l, NULL, "libc", NL_CAT_LOCALE);
++
++  xsetlocale (LC_MESSAGES, "C");
++
++  free (test2_cat);
++  free (abs_de);
++  free (nlspath_de_c);
++  free (nlspath_de_L);
++  free (nlspath_l);
++  free (nlspath_L);
++  free (objpfx);
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit ee48e27846ae649d15d995b2acd74449ee697138
+Author: John David Anglin <danglin@gcc.gnu.org>
+Date:   Sat Dec 12 19:08:35 2026 -0500
+
+    stdlib: Restore FAIL_UNSUPPORTED in test-bz22786 when allocation fails
+    
+    Commit 82d9303976c74c337ef67dda10bf08c2b28aedac ("Remove EXIT_UNSUPPORTED
+    in stdlib/test-bz22786 if path is NULL") removed the NULL check after
+    s390-32 support was dropped, inviting a revert if other architectures
+    encountered allocation failures.
+    
+    On 32-bit targets such as hppa, virtual address space constraints can
+    prevent support_blob_repeat_allocate from mapping the large buffer,
+    returning NULL in repeat.start and causing a segmentation fault.
+    
+    Restore the NULL check using FAIL_UNSUPPORTED, aligning this allocation
+    with the subsequent support_accept_oom handling in the same test and
+    with other tests using support_blob_repeat_allocate.  Add a comment
+    noting virtual address space constraints on 32-bit targets so the check
+    is not mistakenly removed again.
+    
+    Signed-off-by: John David Anglin <danglin@gcc.gnu.org>
+    (cherry picked from commit e2f3bdf093f0b5135860ac0ed1b746893b51fe7b)
+
+diff --git a/stdlib/test-bz22786.c b/stdlib/test-bz22786.c
+index 494fc2adc7..d682fbe1b6 100644
+--- a/stdlib/test-bz22786.c
++++ b/stdlib/test-bz22786.c
+@@ -44,6 +44,11 @@ do_test (void)
+     = support_blob_repeat_allocate ("a", 1, path_len);
+   char *path = repeat.start;
+ 
++  /* 32-bit targets with smaller virtual address spaces (such as hppa)
++     cannot map a >2 GiB buffer.  */
++  if (path == NULL)
++    FAIL_UNSUPPORTED ("cannot allocate %zu-byte buffer", path_len);
++
+   TEST_VERIFY_EXIT (symlink (".", lnk) == 0);
+ 
+   /* Construct very long path = "/tmp/bz22786.XXXX/symlink/aaaa....."  */
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 9e33340bcccb..6d1c4bc07f80 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -51,7 +51,7 @@
 
 let
   version = "2.44";
-  patchSuffix = "-94";
+  patchSuffix = "-109";
   sha256 = "sha256-N/YA8r7zxegwAUcFlWiyouQKetbMxlzpQlVtSUKcxmc=";
 in
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation (
       /*
         No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
          $ git fetch --all -p && git checkout origin/release/2.44/master && git describe
-         glibc-2.44-94-g556261af84
+         glibc-2.44-109-gee48e27846
          $ git show --minimal --reverse glibc-2.44.. ':!ADVISORIES' > 2.44-master.patch
 
         To compare the archive contents zdiff can be used.
