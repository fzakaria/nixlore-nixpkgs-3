From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmd: Adding gcc runtime dependency
Date: Thu, 03 Dec 2015 15:37:50 +0000
Message-ID: <11327.c161678850@nixpkgs.nixlore.dev>
In-Reply-To: <11327@nixpkgs.nixlore.dev>
References: <11327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11327#issuecomment-161678850
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. The wrapping improves the situation so I pushed it to both master and 15.09. I tried to run it with `$PATH` cleared, but that lead to our gcc wrapper (not this wrapper) not to find some utilities like `cat` and `dirname`, so the general situation still isn't perfect.

I haven't pushed the updates, as the tests have failed for me:

```
0.001s PASS release64 std.numeric
0.000s PASS release64 std.outbuffer
5.222s PASS release64 std.parallelism
****** FAIL release64 std.path
core.exception.AssertError@std/path.d(3954): ~root
----------------
??:? _d_unittest_msg [0xf75d98ee]
??:? void std.path.__unittestL3917_73() [0xf659e4e7]
??:? void std.path.__modtest() [0xf65f6486]
??:? [0x4014c7]
??:? runModuleUnitTests [0xf75da51e]
??:? void rt.dmain2._d_run_main(int, char**, extern (C) int function(char[][])*).runAll() [0xf7603846]
??:? void rt.dmain2._d_run_main(int, char**, extern (C) int function(char[][])*).tryExec(scope void delegate()) [0xf76037ef]
??:? _d_run_main [0xf760373f]
??:? [0x40172d]
??:? __libc_start_main [0xf2379994]
posix.mak:356: recipe for target 'unittest/std/path.run' failed
make: *** [unittest/std/path.run] Error 1
```
