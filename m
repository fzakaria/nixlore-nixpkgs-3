From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 23:09:10 +0000
Message-ID: <6772.c93859396@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93859396
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally managed to get a backtrace after being stupid and not adding `enableDebugging` in all the right places:

```
Program received signal SIGILL, Illegal instruction.
dgemm_oncopy () at ../kernel/x86_64/gemm_ncopy_4_opteron.S:115
115     ../kernel/x86_64/gemm_ncopy_4_opteron.S: No such file or directory.
(gdb) bt
#0  dgemm_oncopy () at ../kernel/x86_64/gemm_ncopy_4_opteron.S:115
#1  0x000000000062faa0 in ?? ()
#2  0x0000000000a54c70 in ?? ()
#3  0x00007fffed9f4b7f in dgemm_tn (args=0x7fffffff7880, range_m=0x0, range_n=0x0, sa=0x7fffe7e97040, sb=0x7fffe7ef7140, dummy=0)
    at level3.c:322
#4  0x00007fffed975092 in cblas_dgemm (order=CblasRowMajor, TransA=CblasNoTrans, TransB=CblasTrans, m=1000, n=1000, k=1000, alpha=1, 
    a=0x7fffea639010, lda=1000, b=0x7fffea639010, ldb=140733193389032, beta=0, c=0x7fffe9e97010, ldc=1000) at gemm.c:426
#5  0x00007fffee913193 in dotblas_matrixproduct ()
   from /nix/store/id4qkwrdld1qzxd402a0zsaj8h27b0qi-python3.4-numpy-1.8.2/lib/python3.4/site-packages/numpy/core/_dotblas.cpython-34m.so
#6  0x00007ffff7984240 in PyCFunction_Call (func=0x7fffefef2e48, arg=0x7ffff7e4af48, kw=0x0) at Objects/methodobject.c:99
#7  0x00007ffff7a355b9 in call_function (pp_stack=0x7fffffff7cd8, oparg=2) at Python/ceval.c:4237
#8  0x00007ffff7a2f9d1 in PyEval_EvalFrameEx (f=0x92e998, throwflag=0) at Python/ceval.c:2838
#9  0x00007ffff7a35a5b in fast_function (func=0x7ffff7eee7b8, pp_stack=0x7fffffff9728, n=2, na=2, nk=0) at Python/ceval.c:4334
#10 0x00007ffff7a35756 in call_function (pp_stack=0x7fffffff9728, oparg=2) at Python/ceval.c:4262
#11 0x00007ffff7a2f9d1 in PyEval_EvalFrameEx (f=0xa5c088, throwflag=0) at Python/ceval.c:2838
#12 0x00007ffff7a332dd in PyEval_EvalCodeEx (_co=0x7fffed03da50, globals=0x7fffecf45408, locals=0x0, args=0x7ffff7f575c0, argcount=2, 
    kws=0x7ffff7f575d0, kwcount=0, defs=0x7ffff7f039c8, defcount=1, kwdefs=0x0, closure=0x0) at Python/ceval.c:3588
#13 0x00007ffff7a35b85 in fast_function (func=0x7fffed04aea0, pp_stack=0x7fffffffb388, n=2, na=2, nk=0) at Python/ceval.c:4344
#14 0x00007ffff7a35756 in call_function (pp_stack=0x7fffffffb388, oparg=1) at Python/ceval.c:4262
#15 0x00007ffff7a2f9d1 in PyEval_EvalFrameEx (f=0x7ffff7f57438, throwflag=0) at Python/ceval.c:2838
#16 0x00007ffff7a332dd in PyEval_EvalCodeEx (_co=0x7ffff7ec6c00, globals=0x7ffff7f544c8, locals=0x7ffff7f544c8, args=0x0, argcount=0, 
    kws=0x0, kwcount=0, defs=0x0, defcount=0, kwdefs=0x0, closure=0x0) at Python/ceval.c:3588
#17 0x00007ffff7a239df in PyEval_EvalCode (co=0x7ffff7ec6c00, globals=0x7ffff7f544c8, locals=0x7ffff7f544c8) at Python/ceval.c:775
#18 0x00007ffff7a67a91 in run_mod (mod=0x6e6168, filename=0x7ffff7e47730, globals=0x7ffff7f544c8, locals=0x7ffff7f544c8, 
    flags=0x7fffffffd0f0, arena=0x6c5860) at Python/pythonrun.c:2180
#19 0x00007ffff7a6787f in PyRun_FileExFlags (fp=0x6e5020, filename_str=0x7ffff7fa68e8 "test.py", start=257, globals=0x7ffff7f544c8, 
    locals=0x7ffff7f544c8, closeit=1, flags=0x7fffffffd0f0) at Python/pythonrun.c:2133
#20 0x00007ffff7a65eb0 in PyRun_SimpleFileExFlags (fp=0x6e5020, filename=0x7ffff7fa68e8 "test.py", closeit=1, flags=0x7fffffffd0f0)
    at Python/pythonrun.c:1606
#21 0x00007ffff7a64ff4 in PyRun_AnyFileExFlags (fp=0x6e5020, filename=0x7ffff7fa68e8 "test.py", closeit=1, flags=0x7fffffffd0f0)
    at Python/pythonrun.c:1292
#22 0x00007ffff7a867f0 in run_file (fp=0x6e5020, filename=0x62f910 L"test.py", p_cf=0x7fffffffd0f0) at Modules/main.c:319
#23 0x00007ffff7a874b9 in Py_Main (argc=2, argv=0x602010) at Modules/main.c:751
#24 0x0000000000400e1a in main (argc=2, argv=0x7fffffffd2e8) at ./Modules/python.c:69
```
