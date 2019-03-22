From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc testsuite fails on hydra
Date: Fri, 22 Mar 2019 07:46:02 +0000
Message-ID: <58112.c475523634@nixpkgs.nixlore.dev>
In-Reply-To: <58112@nixpkgs.nixlore.dev>
References: <58112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58112#issuecomment-475523634
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two tests fail.

First problem:

```
 ... runnable/testmmfile.d          -g -link-defaultlib-debug ()
Test runnable/testmmfile.d failed.  The logged output:
/build/ldc-1.14.0-src/build/bin/ldmd2 -conf= -m64 -Irunnable -g -link-defaultlib-debug  -od../../../build/dmd-testsuite-debug/runnable -of../../../build/dmd-testsuite-debug/runnable/testmmfile_0  runnable/testmmfile.d 
../../../build/dmd-testsuite-debug/runnable/testmmfile_0
std.file.FileException@std/file.d(364): test.tmp: No such file or directory
----------------
runtime.d:781 [0x484a58]
runtime.d:1064 [0x484398]
dmain2.d:296 [0x4695e0]
deh.d:24 [0x494cae]
dwarfeh.d:324 [0x46a202]
file.d:240 [0x4196ef]
file.d:364 [0x418ff3]
file.d:313 [0x405ee2]
testmmfile.d:65 [0x405283]
dmain2.d:518 [0x469d2c]
dmain2.d:479 [0x469b32]
dmain2.d:518 [0x469c36]
dmain2.d:479 [0x469b32]
dmain2.d:538 [0x4699e5]
__entrypoint.d:8 [0x406b54]
??:? __libc_start_main [0x7ffff78d3b8d]
start.S:120 [0x404649]


==============================
Test runnable/testmmfile.d failed: expected rc == 0, exited with rc == 1

make[2]: *** [Makefile:347: ../../../build/dmd-testsuite-debug/runnable/testmmfile.d.out] Error 1
```
Failure location: https://github.com/ldc-developers/dmd-testsuite/blob/2433d482b1004934f0904ff93b4f3d7be31c6664/runnable/testmmfile.d#L65

Second problem:

```
==============================
Test compilable/test6461.sh failed. The logged output:
llvm-ar: a.o: No such file or directory.
Error: llvm-ar failed with status: 1
==============================
Test compilable/test6461.sh failed. The xtrace output:
+ source compilable/test6461.sh
++ src=compilable/extra-files/test6461
++ /build/ldc-1.14.0-src/build/bin/ldmd2 -lib -m64 -of../../../build/dmd-testsuite/compilable/test6461a.a -Icompilable/extra-files/test6461 compilable/extra-files/test6461/a.d
+ finish 1
+ set +x
make[2]: *** [Makefile:347: ../../../build/dmd-testsuite/compilable/test6461.sh.out] Error 1
```
Failure location: https://github.com/ldc-developers/dmd-testsuite/blob/2433d482b1004934f0904ff93b4f3d7be31c6664/compilable/test6461.sh#L7
