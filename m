From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: openblass 0.2.14 -> 0.2.15 broke build on darwin
Date: Sat, 07 Nov 2015 15:17:23 +0000
Message-ID: <10866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10866
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea, why.

See: https://github.com/NixOS/nixpkgs/commit/3d87c5f9c3104739c5c47c2d387101afba2b0089

http://www.openblas.net/Changelog.txt

```
make[1]: Entering directory '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-openblas-0.2.15.drv-0/OpenBLAS-0.2.15/exports'                                                     [21/1594]
perl ./gensymbol osx x86_64 _ 1 0  0 0 0 0 "" "" > osx.def
clang -O2 -DMAX_STACK_ALLOC=2048 -DEXPRECISION  -Wall -m64 -DF_INTERFACE_GFORT -fPIC -DDYNAMIC_ARCH -DSMP_SERVER -DNO_WARMUP -DMAX_CPU_NUMBER=64 -DASMNAME=_ -DASMFNAME=__ -DNAME=_ -DCNAME= -DCHAR_NAME=\"_
\" -DCHAR_CNAME=\"\" -DNO_AFFINITY -I.. -all_load -headerpad_max_install_names -install_name /private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-openblas-0.2.15.drv-0/OpenBLAS-0.2.15/export
s/../libopenblasp-r0.2.15.dylib -dynamiclib -o ../libopenblasp-r0.2.15.dylib ../libopenblasp-r0.2.15.a -Wl,-exported_symbols_list,osx.def  
ld: warning: could not create compact unwind for _sgbtrf_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _sgehrd_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _shseqr_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _sormlq_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _sormql_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _sormqr_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _sormrq_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _sormrz_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _spbtrf_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _dhseqr_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _dpbtrf_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _chseqr_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _cpbtrf_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _zpbtrf_: stack subq instruction is too different from dwarf stack size
ld: warning: could not create compact unwind for _dlatm6_: stack subq instruction is too different from dwarf stack size
Undefined symbols for architecture x86_64:
  "__gfortran_concat_string", referenced from:
      _sgesvd_ in libopenblasp-r0.2.15.a(sgesvd.o)
      _shseqr_ in libopenblasp-r0.2.15.a(shseqr.o)
      _sormbr_ in libopenblasp-r0.2.15.a(sormbr.o)
      _sormhr_ in libopenblasp-r0.2.15.a(sormhr.o)
      _sormlq_ in libopenblasp-r0.2.15.a(sormlq.o)
      _sormql_ in libopenblasp-r0.2.15.a(sormql.o)
      _sormqr_ in libopenblasp-r0.2.15.a(sormqr.o)
      ...
  "__gfortran_etime", referenced from:
      _second_ in libopenblasp-r0.2.15.a(second_INT_ETIME.o)
      _dsecnd_ in libopenblasp-r0.2.15.a(dsecnd_INT_ETIME.o)
ld: symbol(s) not found for architecture x86_64
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:105: recipe for target 'libopenblasp-r0.2.15.dylib' failed
make[1]: *** [libopenblasp-r0.2.15.dylib] Error 1
make[1]: Leaving directory '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-openblas-0.2.15.drv-0/OpenBLAS-0.2.15/exports'
Makefile:102: recipe for target 'shared' failed
make: *** [shared] Error 2
builder for ‘/nix/store/bnyrycmwhjs6z9rh0j5q76c8gx2hckv1-openblas-0.2.15.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10866
