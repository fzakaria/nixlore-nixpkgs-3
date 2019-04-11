From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update (ldc: 1.14.0 -> 1.15.0, dmd: 2.084.1 -> 2.085.1, dtools: 2.084.1 -> 2.085.1, dub: 1.13.0 -> 1.14.0)
Date: Thu, 11 Apr 2019 05:38:37 +0000
Message-ID: <59197.c481972515@nixpkgs.nixlore.dev>
In-Reply-To: <59197@nixpkgs.nixlore.dev>
References: <59197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59197#issuecomment-481972515
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I cannot reconstruct precisely which master commit the previous failures were based on - it was master around 7 hrs ago...
> So let's call that a transient issue and hope it doesn't reappear.

I got the information from an ldc developer [1] that this might have to do with llvm 5 so I switched to llvm 8.
It works on Linux but I get errors on Darwin now:

```
Test runnable/test18076.sh failed. The logged output:
Error: /private/var/folders/wq/m1dnr42s42n5msqk2v8l0lfc0000gn/T/nix-build-ldc-1.15.0.drv-0/__stdin_52754-a47f3e3-bc6fc7 failed with status: -1
Error: message: posix_spawn failed: Permission denied
Error: program received signal 1 (Hangup: 1)
==============================
Test runnable/test18076.sh failed. The xtrace output:
+ source runnable/test18076.sh
++ output_file=../../../build/dmd-testsuite/runnable/test18076.log
++ echo 'import std.stdio; void main() { writeln("Success"); }'
++ /private/var/folders/wq/m1dnr42s42n5msqk2v8l0lfc0000gn/T/nix-build-ldc-1.15.0.drv-0/ldc-1.15.0-src/build/bin/ldmd2 -m64 -run -
+ finish 1
+ set +x
make[1]: *** [Makefile:371: ../../../build/dmd-testsuite/runnable/test18076.sh.out] Error 1
 ... ../../../build/dmd-testsuite/runnable/test13742.sh.out - disabled
```
But as @veprbl pointed out that seems to be the same problem as with dmd. ldmd2 is a command line wrapper of ldc to work similarly to dmd and as can be seen in the error log output, there is a '-run' parameter.
I didn't have this problem with llvm 5 before so I guess this test might only be run with newer llvm versions.
I try to switch back to llvm 5 on Darwin for now.

[1] https://forum.dlang.org/post/rsfddgngewcloqucyfco@forum.dlang.org
