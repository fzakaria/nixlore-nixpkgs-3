From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 12 May 2020 16:18:08 +0000
Message-ID: <84072.r410030583@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#pullrequestreview-410030583
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Tested by running ``nixpkgs-review pr 84072 -p python37``, and get the following error (seems to be some artifact of my local PC, hence the approval):

```bash
/build/ccy2ZovP.s: Assembler messages:
/build/ccy2ZovP.s: Fatal error: can't write 62 bytes to section .text of tree-ssa-phiopt.o: 'No space left on device'
/build/ccy2ZovP.s: Fatal error: can't close tree-ssa-phiopt.o: No space left on device
make[3]: *** [Makefile:1116: tree-ssa-phiopt.o] Error 1
make[3]: *** Waiting for unfinished jobs....
../../gcc-9.3.0/gcc/tree-ssa-math-opts.c:3865:1: fatal error: error writing to /build/ccmoyYZ3.s: No space left on device
 3865 | }
      | ^
compilation terminated.
make[3]: *** [Makefile:1116: tree-ssa-math-opts.o] Error 1
../../gcc-9.3.0/gcc/tree-ssa-reassoc.c:6355:1: fatal error: error writing to /build/ccxL3Bnc.s: No space left on device
 6355 | }
      | ^
compilation terminated.
make[3]: *** [Makefile:1116: tree-ssa-reassoc.o] Error 1
rm gcc.pod
make[3]: Leaving directory '/build/build/gcc'
make[2]: *** [Makefile:4830: all-stageprofile-gcc] Error 2
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:22762: stageprofile-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:23016: profiledbootstrap] Error 2
builder for '/nix/store/z272zdw8hqcii4bl8l07vzd60qf6y87y-gcc-9.3.0.drv' failed with exit code 2
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
