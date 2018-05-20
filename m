From: "euantorano" <euantorano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Sun, 20 May 2018 12:30:30 +0000
Message-ID: <40556.c390477439@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-390477439
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, disabling that test is probably the easiest solution.

> On 20 May 2018, at 13:05, Notkea <notifications@github.com> wrote:
>
> Failure is at lib/pure/stats.nim#L361. Floats should not be compared that way since their precision may vary on different architectures (Nim/issues#6747).
>
> @euantorano Maybe should we disable this test?
>
> FAIL: stats.nim C
> Test "lib/pure/stats.nim" in category "lib"
> Failure: reExitcodesDiffer
> Expected:
> exitcode: 0
> Gotten:
> exitcode: 1
> Output:
> stats.nim(361)           stats
> system.nim(3771)         raiseAssert
> system.nim(2833)         sysFatal
> Error: unhandled exception: intercept(rr) == -0.03424657534246611  [AssertionError]
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
