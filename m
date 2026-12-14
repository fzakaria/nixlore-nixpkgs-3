From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc.passthru.tests.withCheck on powerpc64-linux
Date: Mon, 14 Dec 2026 17:54:03 +0000
Message-ID: <601978.c7708609195@nixpkgs.nixlore.dev>
In-Reply-To: <601978@nixpkgs.nixlore.dev>
References: <601978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601978#issuecomment-7708609195
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214175403.FWd5a2le1xE5ANUQiJiZy17FLu4CGbbBoFYpYGme9a4@z>

With `--disable-static-c++-link-check` added to `configureFlags`, the C++ tests will compile & link, but fail to run because `libstdc++` can't be found:

```
gcc -o /build/glibc-2.44/build/assert/test-assert-c++-variadic -pie -Wl,-z,pack-relative-relocs -Wl,-O1 -nostdlib -nostartfiles    -Wl,-z,relro -Wl,--hash-style=both /build/glibc-2.44/build/csu/Scrt1.o /build/glibc-2.44/build/csu/crti.o `gcc  --print-file-name=crtbeginS.o` /build/glibc-2.44/build/assert/test-assert-c++-variadic.o /build/glibc-2.44/build/support/libsupport_nonshared.a -lstdc++ -Wl,-dynamic-linker=/nix/store/l507ns93a2ybsnc59zyacqhvh8v7n243-glibc-2.44-94/lib/ld64.so.1 -Wl,-rpath-link=/build/glibc-2.44/build:/build/glibc-2.44/build/math:/build/glibc-2.44/build/elf:/build/glibc-2.44/build/dlfcn:/build/glibc-2.44/build/nss:/build/glibc-2.44/build/nis:/build/glibc-2.44/build/rt:/build/glibc-2.44/build/resolv:/build/glibc-2.44/build/mathvec:/build/glibc-2.44/build/support:/build/glibc-2.44/build/misc:/build/glibc-2.44/build/debug:/build/glibc-2.44/build/nptl:/nix/store/1myaarbfmmcsd07vk7mnn8cg75yfashx-bootstrap-stage0-glibc-bootstrap-tools/lib/ -lgcc -Wl,--as-needed -lgcc_s -Wl,--no-as-needed /build/glibc-2.44/build/libc.so.6 /build/glibc-2.44/build/libc_nonshared.a -Wl,--as-needed /build/glibc-2.44/build/elf/ld.so -Wl,--no-as-needed -lgcc -Wl,--as-needed -lgcc_s -Wl,--no-as-needed `gcc  --print-file-name=crtendS.o` /build/glibc-2.44/build/csu/crtn.o
[...]
../scripts/evaluate-test.sh assert/test-assert-c++-variadic $? false false > /build/glibc-2.44/build/assert/test-assert-c++-variadic.test-result
/build/glibc-2.44/build/assert/test-assert-c++-variadic: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

I think [this search here in glibc sources](https://sourceware.org/git/?p=glibc.git;a=blob;f=Makeconfig;h=a91a5c81a42470500c8765517d2040a1a880fa7d;hb=HEAD#l734) isn't enough for our build setup? Poking at the compiler that build uses:

```
puna@Yubel ~> /nix/store/649wk0znv5fskmp849j7qnz56754wwrz-bootstrap-stage2-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libgcc_s.so
/nix/store/1myaarbfmmcsd07vk7mnn8cg75yfashx-bootstrap-stage0-glibc-bootstrap-tools/lib/libgcc_s.so
puna@Yubel ~> /nix/store/649wk0znv5fskmp849j7qnz56754wwrz-bootstrap-stage2-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libstdc++.so
/nix/store/wdk6ncflqkmm40qxccyr5icg787j84rq-xgcc-16.2.0-lib/lib/libstdc++.so
```

`/nix/store/wdk6ncflqkmm40qxccyr5icg787j84rq-xgcc-16.2.0-lib/lib` isn't in the list of paths used in that `-Wl,-rpath-link` argument, so I think that's why it can't be found? Compared to setup the final `stdenv.cc` uses, where `libgcc_s.so` and `libstdc++.so` are next to each other:

```
puna@Yubel ~> /nix/store/k2ynr4vmkfjp7h8xpki0hs396ggbvqw6-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libgcc_s.so
/nix/store/vw3h3l031y4zqy2pf7bralswvx6k5yih-gcc-16.2.0-lib/lib/libgcc_s.so
puna@Yubel ~> /nix/store/k2ynr4vmkfjp7h8xpki0hs396ggbvqw6-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libstdc++.so
/nix/store/vw3h3l031y4zqy2pf7bralswvx6k5yih-gcc-16.2.0-lib/lib/libstdc++.so
```

…and the setup during `glibc` on x86_64-linux (maybe different due to minimal bootstrap? haven't looked too deeply there, maybe related to x86_64-linux now using the minimal-bootstrap route…):

```
puna@Carlos:~/Development/nixpkgs
↪ /nix/store/8vxwi6b46h1ssw7hc29g66n0982gsvyl-bootstrap-stage2-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libgcc_s.so
/nix/store/8ybnfyfyrmvhnswcb9a1kah9h3jybjvn-xgcc-16.2.0-lib/lib/libgcc_s.so

puna@Carlos:~/Development/nixpkgs
↪ /nix/store/8vxwi6b46h1ssw7hc29g66n0982gsvyl-bootstrap-stage2-gcc-wrapper-16.2.0/bin/gcc -print-file-name=libstdc++.so
/nix/store/8ybnfyfyrmvhnswcb9a1kah9h3jybjvn-xgcc-16.2.0-lib/lib/libstdc++.so
```
