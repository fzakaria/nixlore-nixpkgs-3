From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc: fix cross build of dependent packages
Date: Sun, 03 Feb 2019 20:23:11 +0000
Message-ID: <54402.c460084931@nixpkgs.nixlore.dev>
In-Reply-To: <54402@nixpkgs.nixlore.dev>
References: <54402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54402#issuecomment-460084931
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I fixed a related (but in a way entirely unrelated) issue when cross-compiling boehmgc w/musl: #55133 .

I think builtin atomic support is reasonable assumption, and libatomic_ops's README.md opens with:

> IN NEW CODE, PLEASE USE C11 OR C++14 STANDARD ATOMICS INSTEAD OF THIS PACKAGE.

I'm slightly uncertain about how a gc using C11 atomics would interact with C++ atomics or gcc/clang atomic compatibility.  I suppose those issues are the same either way, that is unless libatomic_ops does something clever (so the atomics are only used for internal consistency)? Anyway this hopefully is not a concern and one I'm only even considering from reading discussions of similar on llvm/libc++ development (where circumstances are perhaps different).

On the "random things I read but aren't likely our situation but just in case" earlier this month glibc
moved to using builtin atomics (replacing routines that weren't libatomic_ops) and then reverted due to performance regressions on POWER and aarch32:
https://sourceware.org/ml/libc-alpha/2019-01/msg00381.html

So perhaps worth keeping an eye on.  All that said I think this is fine, and all those concerns above aren't valid if this only aligns with non-cross behavior which is what it sounds like O:).
