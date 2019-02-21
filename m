From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Thu, 21 Feb 2019 14:20:21 +0000
Message-ID: <56121.c466016403@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466016403
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I can’t run the above for what is likely an unrelated problem with nixpkgs HEAD:
```
[100%] Running all regression tests
/nix/store/954lfsfiv9vhrfgq9r7i52aijnzrhidv-python-2.7.15/bin/python2.7 /tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/./bin/llvm-lit -sv /tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/utils/lit /tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/test
llvm-lit: /tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/utils/lit/tests/lit.cfg:61: warning: Could not import psutil. Some tests will be skipped and the --timeout command line argument will not work.
-- Testing: 23291 tests, 8 threads --
Testing: 0 .. 10..
FAIL: LLVM :: CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll (5120 of 23291)
******************** TEST 'LLVM :: CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll' FAILED ********************
Script:
--
/tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/bin/llc -march=amdgcn -mcpu=verde -verify-machineinstrs < /tmp/nix-build-llvm-6.0.1.drv-0/llvm/test/CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll | /tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/bin/FileCheck -check-prefix=GCN -check-prefix=SI /tmp/nix-build-llvm-6.0.1.drv-0/llvm/test/CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll
/tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/bin/llc -march=amdgcn -mcpu=tonga -verify-machineinstrs < /tmp/nix-build-llvm-6.0.1.drv-0/llvm/test/CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll | /tmp/nix-build-llvm-6.0.1.drv-0/llvm/build/bin/FileCheck -check-prefix=GCN -check-prefix=VI /tmp/nix-build-llvm-6.0.1.drv-0/llvm/test/CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll
--
Exit Code: 1

Command Output (stderr):
--
<stdin>:107:40: error: GCN-NOT: string occurred!
 .amd_amdgpu_isa "amdgcn-unknown-linux-android-gfx601"
                                       ^
/tmp/nix-build-llvm-6.0.1.drv-0/llvm/test/CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll:28:12: note: GCN-NOT: pattern specified here
; GCN-NOT: and
           ^

--

********************
Testing: 0 .. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90..

1 warning(s) in tests.
Testing Time: 252.31s
********************
Failing Tests (1):
    LLVM :: CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll

  Expected Passes    : 22189
  Expected Failures  : 138
  Unsupported Tests  : 963
  Unexpected Failures: 1
make[3]: *** [CMakeFiles/check-all.dir/build.make:58: CMakeFiles/check-all] Error 1
make[3]: Leaving directory '/tmp/nix-build-llvm-6.0.1.drv-0/llvm/build'
make[2]: *** [CMakeFiles/Makefile2:361: CMakeFiles/check-all.dir/all] Error 2
make[2]: Leaving directory '/tmp/nix-build-llvm-6.0.1.drv-0/llvm/build'
make[1]: *** [CMakeFiles/Makefile2:368: CMakeFiles/check-all.dir/rule] Error 2
make[1]: Leaving directory '/tmp/nix-build-llvm-6.0.1.drv-0/llvm/build'
make: *** [Makefile:251: check-all] Error 2
builder for '/nix/store/x461sarmy3rw3k8v3dr7p7rx82ycgai8-llvm-6.0.1.drv' failed with exit code 2
```
