From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 08:57:19 +0000
Message-ID: <44137.c408593532@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408593532
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

julia fails it's libgit test with the new version:

```
Exception running test libgit2 :
On worker 8:
LoadError: There was an error during testing
 in record at ./test.jl:397
 in do_test at ./test.jl:281
 in #351 at /build/source/test/libgit2.jl:209
 in mktempdir at ./file.jl:286
 in mktempdir at ./file.jl:284
 in macro expansion at ./util.jl:230 [inlined]
 in runtests at /build/source/test/testdefs.jl:7
 in #16 at /build/source/test/runtests.jl:44
 in #645 at ./multi.jl:1421
 in run_work_thunk at ./multi.jl:1001
 in macro expansion at ./multi.jl:1421 [inlined]
 in #644 at ./event.jl:68
while loading /build/source/test/libgit2.jl, in expression starting on line 130
ERROR: LoadError: Some tests exited with errors.
 in (::##11#19)() at /build/source/test/runtests.jl:72
 in cd(::##11#19, ::String) at ./file.jl:59
while loading /build/source/test/runtests.jl, in expression starting on line 26
make[1]: *** [Makefile:12: all] Error 1
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:577: testall] Error 2
```
