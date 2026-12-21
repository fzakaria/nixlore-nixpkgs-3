From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git: 24.0.0-unstable-2026-12-06 -> 24.0.0-unstable-2026-12-27
Date: Mon, 21 Dec 2026 21:29:06 +0000
Message-ID: <602172.c7927187713@nixpkgs.nixlore.dev>
In-Reply-To: <602172@nixpkgs.nixlore.dev>
References: <602172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602172#issuecomment-7927187713
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221212906.aGK3nEixEazQDIWWu1GRFKKLbcI6LDKStx07C0W4zQE@z>

rebased on latest master, when i try to build on x86_64-linux, i'm seeing `llvmPackages_git.llvm` fail with
```
llvm-24.0.0-unstable> FAIL: LLVM :: tools/gold/PowerPC/mtriple.ll (64794 of 73585)
llvm-24.0.0-unstable> ******************** TEST 'LLVM :: tools/gold/PowerPC/mtriple.ll' FAILED ********************
llvm-24.0.0-unstable> Exit Code: 1
llvm-24.0.0-unstable>
llvm-24.0.0-unstable> Command Output (stdout):
llvm-24.0.0-unstable> --
llvm-24.0.0-unstable> # RUN: at line 3
llvm-24.0.0-unstable> /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/bin/llvm-as /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/test/tools/gold/PowerPC/mtriple.ll -o /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp.o
llvm-24.0.0-unstable> # executed command: /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/bin/llvm-as /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/test/tools/gold/PowerPC/mtriple.ll -o /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp.o
llvm-24.0.0-unstable> # RUN: at line 4
llvm-24.0.0-unstable> /nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0/bin/ld.bfd -plugin /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/lib/LLVMgold.so -m elf32ppc     -plugin-opt=mtriple=powerpc-linux-gnu     -plugin-opt=obj-path=/build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp3.o     -shared /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp.o -o /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp2
llvm-24.0.0-unstable> # executed command: /nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0/bin/ld.bfd -plugin /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/lib/LLVMgold.so -m elf32ppc -plugin-opt=mtriple=powerpc-linux-gnu -plugin-opt=obj-path=/build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp3.o -shared /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp.o -o /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test/tools/gold/PowerPC/Output/mtriple.ll.tmp2
llvm-24.0.0-unstable> # .---command stderr------------
llvm-24.0.0-unstable> # | /nix/store/s416crz0daqjbma8bmcb0rwadzvdq0vk-binutils-2.46/bin/ld.bfd: unrecognised emulation mode: elf32ppc
llvm-24.0.0-unstable> # | Supported emulations: elf_x86_64 elf_i386 elf32_x86_64 elf_iamcu
llvm-24.0.0-unstable> # `-----------------------------
llvm-24.0.0-unstable> # error: command failed with exit status: 1
llvm-24.0.0-unstable>
llvm-24.0.0-unstable> --
llvm-24.0.0-unstable>
llvm-24.0.0-unstable> ********************

-- snip --

llvm-24.0.0-unstable> ********************
llvm-24.0.0-unstable> Failed Tests (1):
llvm-24.0.0-unstable>   LLVM :: tools/gold/PowerPC/mtriple.ll
llvm-24.0.0-unstable>
llvm-24.0.0-unstable>
llvm-24.0.0-unstable> Testing Time: 650.05s
llvm-24.0.0-unstable>
llvm-24.0.0-unstable> Total Discovered Tests: 85013
llvm-24.0.0-unstable>   Skipped          :    18 (0.02%)
llvm-24.0.0-unstable>   Unsupported      :  2496 (2.94%)
llvm-24.0.0-unstable>   Passed           : 82318 (96.83%)
llvm-24.0.0-unstable>   Expectedly Failed:   180 (0.21%)
llvm-24.0.0-unstable>   Failed           :     1 (0.00%)
llvm-24.0.0-unstable> FAILED: [code=1] CMakeFiles/check-all /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/CMakeFiles/check-all
llvm-24.0.0-unstable> cd /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build && /nix/store/vgfq8g4zisg2nq6y3ixxcfkyalxslzhc-python3-3.14.10-env/bin/python3.14 /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/./bin/llvm-lit --verbose -j16 --param polly_site_config=/build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/tools/polly/test/Unit/lit.site.cfg /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/utils/mlgo-utils /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/tools/polly/test /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/utils/lit /build/llvm-src-24.0.0-unstable-2026-12-20/llvm/build/test
llvm-24.0.0-unstable> ninja: build stopped: subcommand failed.
```

does it build for you?
