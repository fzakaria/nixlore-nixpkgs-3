From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-4.9.3: Failed to link on AMD64
Date: Tue, 17 Nov 2015 21:40:52 +0000
Message-ID: <11104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11104
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building geany from scratch, the linkage of gcc-4.9.3 fails. This happens at revision a7e8addf98feb2e9b7eeb0f1251645a35e3eb6cb. This happens on an Nix running on Debian Unstable

```
g++   -g -DIN_GCC    -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-format -Wmissing-format-attribute -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings -fno-common  -DHAVE_CONFIG_H  -o cc1plus \
      cp/cp-lang.o c-family/stub-objc.o cp/call.o cp/decl.o cp/expr.o cp/pt.o cp/typeck2.o cp/class.o cp/decl2.o cp/error.o cp/lex.o cp/parser.o cp/ptree.o cp/rtti.o cp/typeck.o cp/cvt.o cp/except.o cp/friend.o cp/init.o cp/method.o cp/search.o cp/semantics.o cp/tree.o cp/repo.o cp/dump.o cp/optimize.o cp/mangle.o cp/cp-objcp-common.o cp/name-lookup.o cp/cxx-pretty-print.o cp/cp-cilkplus.o cp/cp-gimplify.o cp/cp-array-notation.o cp/lambda.o cp/vtable-class-hierarchy.o attribs.o incpath.o c-family/c-common.o c-family/c-cppbuiltin.o c-family/c-dump.o c-family/c-format.o c-family/c-gimplify.o c-family/c-lex.o c-family/c-omp.o c-family/c-opts.o c-family/c-pch.o c-family/c-ppoutput.o c-family/c-pragma.o c-family/c-pretty-print.o c-family/c-semantics.o c-family/c-ada-spec.o c-family/c-cilkplus.o c-family/array-notation-common.o c-family/cilk.o c-family/c-ubsan.o i386-c.o glibc-c.o cc1plus-checksum.o libbackend.a main.o tree-browser.o libcommon-target.a libcommon.a ../libcpp/libcpp.a ../libdecnumber/libdecnumber.a libcommon.a ../libcpp/libcpp.a   ../libbacktrace/.libs/libbacktrace.a ../libiberty/libiberty.a ../libdecnumber/libdecnumber.a  -L/nix/store/b5j17k1j5iwcp7rjdwvz5lg3rpdhab81-cloog-0.18.0/lib -lcloog-isl -L/nix/store/prgdhzas7rp9jvk6pmjkzfpjg1x6lbh5-isl-0.11.1/lib -lisl -L/nix/store/1nbb65lw3v4njxypbwx71r91sn41wkc8-gmp-5.1.3/lib -L/nix/store/1gw5i6cz9zl6viqr30i0b03hyqrs2awd-mpfr-3.1.3/lib -L/nix/store/jvpwfncpapdd756zlvma25fyz06qcvq1-libmpc-1.0.3/lib -lmpc -lmpfr -lgmp -rdynamic -ldl  -lz
collect2: error: ld returned 1 exit status
make[3]: *** [lto1] Error 1
make[3]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[3]: *** [cc1plus] Error 1
collect2: error: ld returned 1 exit status
make[3]: *** [cc1] Error 1
rm gcc.pod
make[3]: Leaving directory `/tmp/nix-build-gcc-4.9.3.drv-0/build/gcc'
make[2]: *** [all-stage1-gcc] Error 2
make[2]: Leaving directory `/tmp/nix-build-gcc-4.9.3.drv-0/build'
make[1]: *** [stage1-bubble] Error 2
make[1]: Leaving directory `/tmp/nix-build-gcc-4.9.3.drv-0/build'
make: *** [profiledbootstrap] Error 2
builder for ‘/nix/store/rpa6hx6wi0l40w6q21ia6g8nd655h2hr-gcc-4.9.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/a1618x2806slj88gyxc944v0xhc84j6f-gcc-wrapper-4.9.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/qn2kr4mlgczdasswhjqgqfbvhqrv8n69-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0y7wy8c25f9z1ll4cl1x3vi0vvxqp424-geany-with-vte-1.26.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0y7wy8c25f9z1ll4cl1x3vi0vvxqp424-geany-with-vte-1.26.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11104
