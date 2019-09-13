From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 13 Sep 2019 20:56:10 +0000
Message-ID: <55848.c531388318@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-531388318
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a tiny bit of progress with the above issue:
```
$ find /nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib/ -type file -print -exec sh -c "xxd -u {} | grep -e 'CA\s*FE\s*BA\s*BE\s*00\s*00\s*00\s*02' " \;
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_rt.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_intel_thread.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_blacs_mpich_lp64.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_intel_ilp64.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_vml_avx2.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libiompstubs5.a
00000000: CAFE BABE 0000 0002 0000 0007 0000 0003  ................
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_vml_avx.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_pgi_thread.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//locale/en_US/mkl_msg.cat
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_lapack95_lp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_mc.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_tbb_thread.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_core.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_vml_avx512.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libtbbmalloc.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_vml_mc.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_tbb_thread.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_avx.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libiomp5.dylib
00000000: CAFE BABE 0000 0002 0000 0007 0000 0003  ................
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_sequential.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_blas95_ilp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_cdft_core.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libiomp5_db.dylib
00000000: CAFE BABE 0000 0002 0000 0007 0000 0003  ................
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_scalapack_ilp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_blacs_mpich_ilp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_lapack95_ilp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_blacs_mpich_ilp64.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_cdft_core.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_core.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_blas95_lp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_mc3.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_intel_lp64.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_intel_lp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_scalapack_ilp64.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_intel_ilp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_scalapack_lp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_blacs_mpich_lp64.a
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_sequential.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_avx512.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_vml_mc2.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libtbbmalloc_proxy.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//license.txt
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libtbb.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libiomp5.a
00000000: CAFE BABE 0000 0002 0000 0007 0000 0003  ................
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_intel_thread.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_vml_mc3.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libiompstubs5.dylib
00000000: CAFE BABE 0000 0002 0000 0007 0000 0003  ................
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_scalapack_lp64.dylib
/nix/store/4fggrw8f06g3ryw4sya6nkv6hzzhi82j-mkl-2019.3.199/lib//libmkl_avx2.dylib
```
