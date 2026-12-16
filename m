From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc.passthru.tests.withCheck on {aarch64,powerpc64}-linux
Date: Wed, 16 Dec 2026 16:08:48 +0000
Message-ID: <601978.c7777369436@nixpkgs.nixlore.dev>
In-Reply-To: <601978@nixpkgs.nixlore.dev>
References: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7777369436
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First attempt on powerpc64-linux with the above diff gave 1 remaining test failure of `nss/tst-nss-files-hosts-getent`. Logs sadly don't actually say what the issue was though…

```
env GCONV_PATH=/build/glibc-2.44/build/iconvdata LOCPATH=/build/glibc-2.44/build/localedata LC_ALL=C    /build/glibc-2.44/build/elf/ld64.so.1 --library-path /build/glibc-2.44/build:/build/glibc-2.44/build/math:/build/glibc-2.44/build/elf:/build/glibc-2.44/build/dlfcn:/build/glibc-2.44/build/nss:/build/glibc-2.44/build/nis:/build/glibc-2.44/build/rt:/build/glibc-2.44/build/resolv:/build/glibc-2.44/build/mathvec:/build/glibc-2.44/build/support:/build/glibc-2.44/build/misc:/build/glibc-2.44/build/debug:/build/glibc-2.44/build/nptl:/nix/store/1myaarbfmmcsd07vk7mnn8cg75yfashx-bootstrap-stage0-glibc-bootstrap-tools/lib/:/nix/store/1myaarbfmmcsd07vk7mnn8cg75yfashx-bootstrap-stage0-glibc-bootstrap-tools/lib/ /build/glibc-2.44/build/nss/tst-nss-files-hosts-getent  > /build/glibc-2.44/build/nss/tst-nss-files-hosts-getent.out; \
../scripts/evaluate-test.sh nss/tst-nss-files-hosts-getent $? false false > /build/glibc-2.44/build/nss/tst-nss-files-hosts-getent.test-result
[...]
../scripts/merge-test-results.sh -s /build/glibc-2.44/build/nss/ nss \
  bug17079 check-abi-libnss_compat check-abi-libnss_db check-abi-libnss_files check-installed-headers-c check-installed-headers-cxx check-obsolete-constructs check-wrapper-headers test-digits-dots test-netdb test-rpcent testgrp tst-cancel-getpwuid_r tst-default-domain tst-fgetsgent_r tst-field tst-getaddrinfo tst-getaddrinfo2 tst-getaddrinfo3 tst-gethnm tst-getpw tst-gshadow tst-nss-files-alias-leak tst-nss-files-alias-truncated tst-nss-files-hosts-erange tst-nss-files-hosts-getent tst-nss-files-hosts-multi tst-nss-files-network tst-nss-getpwent tst-nss-hash tst-nss-malloc-failure-getlogin_r tst-nss-test1 tst-nss-test2 tst-nss-test4 tst-nss-test5 tst-nss-test_errno tst-putgrent tst-putpwent tst-putsgent tst-putspent tst-rfc3484 tst-rfc3484-2 tst-rfc3484-3 tst-sgetsgent tst-shadow tst_fgetgrent \
  > /build/glibc-2.44/build/nss/subdir-tests.sum
[...]
scripts/merge-test-results.sh -s /build/glibc-2.44/build/ "" \
  c++-types-check check-installed-headers-c check-installed-headers-cxx check-local-headers check-wrapper-headers link-static-libc lint-makefiles \
  > /build/glibc-2.44/build/subdir-tests.sum
scripts/merge-test-results.sh -t /build/glibc-2.44/build/ subdir-tests.sum \
  . argp assert catgets conform csu ctype debug dirent dlfcn elf gmon gnulib hesiod iconv iconvdata inet intl io libio locale localedata login malloc manual math mathvec misc nis nptl nptl_db nscd nss po posix resolv resource rt setjmp signal socket stdio-common stdlib stri
ng sunrpc support sysvipc termios time timezone wcsmbs wctype \
  > /build/glibc-2.44/build/tests.sum
[...]
FAIL: nss/tst-nss-files-hosts-getent
```

On a second attempt with `--keep-failed`, it passed. Seems flaky, will be retrying this afew times I guess…

---

Would be nice if we could add a print-out of the actual failed tests' logs, otherwise flakiness like this is annoying to debug… `installCheckPhase` on this hardware takes ~ 4h to complete, even with the `installCheckTarget = "check-parallel"` change proposed in #600742.
