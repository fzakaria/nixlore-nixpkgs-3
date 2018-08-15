From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Wed, 15 Aug 2018 00:13:16 +0000
Message-ID: <45013.c413055302@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413055302
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay here's the situation. There are three (maybe four) `BLAS` libraries we could use: `openblas`, `blas`, `Accelerate`, and maybe `atlas`. It seems like `openblas` is what we'd like to use, but it doesn't work on darwin:
```
==============================================
   FFLAS-FFPACK 2.3.2: tests/test-suite.log
==============================================

# TOTAL: 33
# PASS:  11
# SKIP:  0
# XFAIL: 0
# FAIL:  22
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test-fger
===============

FAIL test-fger (exit status: 139)

FAIL: test-ftrsv
================

Checking with Modular<double> mod 36289873
FAIL test-ftrsv (exit status: 139)

FAIL: test-ftrtri
=================

Checking with Modular<double> mod 131
Checking FTRTRI_Lower_Unit....................PASSED (0.031471)
Checking FTRTRI_Upper_Unit....................PASSED (0.017059)
Checking FTRTRI_Lower_NonUnit.................PASSED (0.023665)
Checking FTRTRI_Upper_NonUnit.................PASSED (0.021203)
Checking with Modular<double> mod 13
Checking FTRTRI_Lower_Unit....................PASSED (0.018172)
Checking FTRTRI_Upper_Unit....................PASSED (0.020317)
Checking FTRTRI_Lower_NonUnit.................PASSED (0.016548)
Checking FTRTRI_Upper_NonUnit.................PASSED (0.00784)
Checking with Modular<double> mod 33811
Checking FTRTRI_Lower_Unit....................PASSED (0.004757)
Checking FTRTRI_Upper_Unit....................PASSED (0.004347)
Checking FTRTRI_Lower_NonUnit.................PASSED (0.004994)
Checking FTRTRI_Upper_NonUnit.................PASSED (0.007178)
Checking with ModularBalanced<double> mod 131
FAIL test-ftrtri (exit status: 139)

FAIL: test-ftrmv
================

Checking with Modular<double> mod 646771
Checking FTRMV_Lower_NoTrans_Unit............PASSED (0.004181)
FAIL test-ftrmv (exit status: 139)

FAIL: test-ftrsm
================

Checking with Modular<double> mod 1547437
FAIL test-ftrsm (exit status: 139)

FAIL: test-ftrsm-check
======================

FAIL test-ftrsm-check (exit status: 139)

FAIL: test-ftrmm
================

Checking with Modular<double> mod 61
FAIL test-ftrmm (exit status: 139)

FAIL: test-fgemm
================

Checking ..........................Modular<double> mod 1747 ...  ** On entry to DGEMM  parameter number 10 had an illegal value
 ** On entry to DGEMM  parameter number 10 had an illegal value
 ** On entry to DGEMM  parameter number 10 had an illegal value
 ** On entry to DGEMM  parameter number 10 had an illegal value
 ** On entry to DGEMM  parameter number 10 had an illegal value
 ** On entry to DGEMM  parameter number 10 had an illegal value
FAIL
a   :1, b   : 0
m   :16, n   : 44, k   : 36
ldA :48, ldB : 47, ldC : 45
Error C[0,0]=813 D[0,0]=202
Error C[0,1]=205 D[0,1]=612
Error C[0,2]=256 D[0,2]=1713
Error C[0,3]=102 D[0,3]=494
Error C[0,4]=872 D[0,4]=631
Error C[0,5]=165 D[0,5]=699
Error C[0,6]=1299 D[0,6]=1459
Error C[0,7]=246 D[0,7]=70
Error C[0,8]=1737 D[0,8]=1069
Error C[0,9]=592 D[0,9]=1088
Error C[0,10]=401 D[0,10]=637
Error C[0,11]=396 D[0,11]=1058
Error C[0,12]=1587 D[0,12]=848
Error C[0,13]=1498 D[0,13]=838
Error C[0,14]=1695 D[0,14]=1059
Error C[0,15]=196 D[0,15]=974
Error C[0,16]=290 D[0,16]=1518
Error C[0,17]=1634 D[0,17]=1479
Error C[0,18]=213 D[0,18]=1132
Error C[0,19]=769 D[0,19]=1695
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
FAILED
FAIL test-fgemm (exit status: 1)

FAIL: test-fgemm-check
======================

FAIL test-fgemm-check (exit status: 139)

FAIL: test-lu
=============

FAIL test-lu (exit status: 139)

FAIL: test-pluq-check
=====================

FAIL test-pluq-check (exit status: 139)

FAIL: test-fsyrk
================

Checking with Modular<double> mod 5
FAIL test-fsyrk (exit status: 139)

FAIL: test-fsytrf
=================

FAIL test-fsytrf (exit status: 139)

FAIL: test-invert-check
=======================

 -q 131071 -n 1000 -i 3 -s 1534291159349551
FAIL test-invert-check (exit status: 139)

FAIL: test-rankprofiles
=======================

FAIL test-rankprofiles (exit status: 139)

FAIL: test-det-check
====================

init: 0.00863194s (0.02807 cpu) [1]
FAIL test-det-check (exit status: 139)

FAIL: test-echelon
==================

FAIL test-echelon (exit status: 139)

FAIL: test-charpoly
===================

FAIL test-charpoly (exit status: 139)

FAIL: test-charpoly-check
=========================

FAIL test-charpoly-check (exit status: 139)

FAIL: test-minpoly
==================

FAIL test-minpoly (exit status: 139)

FAIL: test-solve
================

FAIL test-solve (exit status: 139)

FAIL: test-fgemv
================

FAIL test-fgemv (exit status: 139)

============================================================================
Testsuite summary for FFLAS-FFPACK 2.3.2
============================================================================
# TOTAL: 33
# PASS:  11
# SKIP:  0
# XFAIL: 0
# FAIL:  22
# XPASS: 0
# ERROR: 0
```
I looked at `test-fger` in `lldb`, and it seemed like the problem was within a call to an `openblas` function `cblas_dger`:
```
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=EXC_I386_GPFLT)
    frame #0: 0x0000000102ec6e50 libopenblasp-r0.3.1.dylib`daxpy_kernel_8 + 16
libopenblasp-r0.3.1.dylib`daxpy_kernel_8:
->  0x102ec6e50 <+16>: vmovups (%rdx,%rax,8), %ymm12
    0x102ec6e55 <+21>: vmovups 0x20(%rdx,%rax,8), %ymm13
    0x102ec6e5b <+27>: vmovups 0x40(%rdx,%rax,8), %ymm14
    0x102ec6e61 <+33>: vmovups 0x60(%rdx,%rax,8), %ymm15
Target 0: (test-fger) stopped.
(lldb) up
frame #1: 0x0000000102ec69cb libopenblasp-r0.3.1.dylib`daxpy_k_HASWELL + 91
libopenblasp-r0.3.1.dylib`daxpy_k_HASWELL:
    0x102ec69cb <+91>:  cmpq   %r14, %rbx
    0x102ec69ce <+94>:  jge    0x102ec6e27               ; <+1207>
    0x102ec69d4 <+100>: movsd  -0x38(%rbp), %xmm0        ; xmm0 = mem[0],zero
    0x102ec69d9 <+105>: movq   %r14, %rax
(lldb) up
frame #2: 0x0000000102ece2e9 libopenblasp-r0.3.1.dylib`dger_k_HASWELL + 185
libopenblasp-r0.3.1.dylib`dger_k_HASWELL:
    0x102ece2e9 <+185>: movsd  -0x30(%rbp), %xmm1        ; xmm1 = mem[0],zero
    0x102ece2ee <+190>: movq   %r12, %rcx
    0x102ece2f1 <+193>: movq   %r15, %r12
    0x102ece2f4 <+196>: addq   $0x20, %rsp
(lldb) up
frame #3: 0x00000001001fcadb libopenblasp-r0.3.1.dylib`cblas_dger + 507
libopenblasp-r0.3.1.dylib`cblas_dger:
    0x1001fcadb <+507>: jmp    0x1001fcafd               ; <+541>
    0x1001fcadd <+509>: movq   %r13, %rdi
    0x1001fcae0 <+512>: movq   %r12, %rsi
    0x1001fcae3 <+515>: movq   %rcx, %rdx
(lldb) up
test-fger was compiled with optimization - stepping may behave oddly; variables may not be available.
frame #4: 0x000000010000ce26 test-fger`FFLAS::fger(F=<unavailable>, M=44, N=36, alpha=<unavailable>, x=0x0000000104701910, incx=1, y=0x0000000104701af0, incy=<unavailable>, A=<unavailable>, lda=<unavailable>, H=0x00007ffeefbfe538) at fflas_fger.inl:185 [opt]
   182 	#ifdef __FFLASFFPACK_OPENBLAS_NUM_THREADS
   183 			openblas_set_num_threads(__FFLASFFPACK_OPENBLAS_NUM_THREADS);
   184 	#endif
-> 185 			cblas_dger( CblasRowMajor, (int)M, (int)N, alpha, x, (int)incx, y, (int)incy, A, (int)lda );
   186 		}
   187 	
   188 		template<class Field>
```
`Accelerate` is made just for mac so it should be well-tuned, so that seems like it's our second choice. Unfortunately it has one failing test:
```
==============================================
   FFLAS-FFPACK 2.3.2: tests/test-suite.log
==============================================

# TOTAL: 33
# PASS:  32
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test-ftrsm
================

Checking with Modular<double> mod 10103
Checking FTRSM_Lower_Left_NoTrans_Unit............PASSED (0.003281)
Checking FTRSM_Upper_Left_NoTrans_Unit............PASSED (0.002883)
libc++abi.dylib: terminating with uncaught exception of type FailureFgemmCheck
Checking FTRSM_Lower_Left_Trans_Unit..............FAIL test-ftrsm (exit status: 134)
```
This may or may not be a bug, because the [README](https://github.com/linbox-team/fflas-ffpack/blob/master/README.md) says it is, but [the issue it links to](https://github.com/linbox-team/fflas-ffpack/issues/29) is closed, so I'm confused.

So, then, we settle for `blas` and it build no problem. I haven't had a chance to get `atlas` building to see if that'll work.
