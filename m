From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: fix cross-compilation (buildInputs -> nativeBuildInputs)
Date: Sun, 21 Jun 2015 11:30:29 +0000
Message-ID: <8433.c113886298@nixpkgs.nixlore.dev>
In-Reply-To: <8433@nixpkgs.nixlore.dev>
References: <8433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8433#issuecomment-113886298
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington: Ugh, it still fails in latest staging branch. But now for completely different reasons:
```
$ nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l
...
Sparse_Row.inlines.hh:51:72: note: candidate is:
In file included from /nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/bits/stl_algobase.h:66:0,
                 from /nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/bits/char_traits.h:39,
                 from /nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/ios:40,
                 from /nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/ostream:38,
                 from /nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/iostream:39,
                 from checked.defs.hh:28,
                 from Checked_Number.defs.hh:28,
                 from Coefficient.types.hh:16,
                 from Linear_Expression.defs.hh:36,
                 from Constraint.defs.hh:36,
                 from Constraint.cc:25:
/nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/bits/stl_iterator_base_funcs.h:114:5: note: template<class _InputIterator> typename std::iterator_traits<_Iterator>::difference_type std::distance(_InputIterator, _InputIterator)
     distance(_InputIterator __first, _InputIterator __last)
     ^
/nix/store/s7vl9h5xyryz2yi3awaw6k2wv0l1difs-gcc-4.9.2-armv7l-unknown-linux-gnueabi-stage-final/armv7l-unknown-linux-gnueabi/include/c++/4.9.2/bits/stl_iterator_base_funcs.h:114:5: note:   substitution of deduced template arguments resulted in errors seen above
guessing yes
checking for __xpg4... no
checking dynamic linker characteristics... no
checking whether link(2) dereferences a symlink... guessing no
checking whether linkat(,AT_SYMLINK_FOLLOW) works... Makefile:1342: recipe for target 'Constraint.lo' failed
make[3]: *** [Constraint.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-ppl-1.0-armv7l-unknown-linux-gnueabi.drv-0/ppl-1.0/src'
Makefile:1128: recipe for target 'all' failed
make[2]: *** [all] Error 2
make[2]: Leaving directory '/tmp/nix-build-ppl-1.0-armv7l-unknown-linux-gnueabi.drv-0/ppl-1.0/src'
need runtime check
Makefile:471: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-ppl-1.0-armv7l-unknown-linux-gnueabi.drv-0/ppl-1.0'
checking whether linkat handles trailing slash correctly... Makefile:400: recipe for target 'all' failed
make: *** [all] Error 2
guessing yes
checking whether locale.h conforms to POSIX:2001... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for shl_load... yes
checking whether locale.h defines locale_t... builder for ‘/nix/store/g2xfwyb36xj2ssc287y5gmdv87fjqbx7-ppl-1.0-armv7l-unknown-linux-gnueabi.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/b7vdz6q4spq9jvqhazy34j75mlyqdbna-cloog-ppl-0.15.11-armv7l-unknown-linux-gnueabi.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sqjicrchpm2b9f3v6ln8mp8xz8fygshv-build.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/sqjicrchpm2b9f3v6ln8mp8xz8fygshv-build.drv’ failed

```
