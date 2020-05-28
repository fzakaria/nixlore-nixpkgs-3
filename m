From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.0.0 -> 1.0.5
Date: Thu, 28 May 2020 11:24:52 +0000
Message-ID: <88681.c635281011@nixpkgs.nixlore.dev>
In-Reply-To: <88681@nixpkgs.nixlore.dev>
References: <88681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88681#issuecomment-635281011
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I'm really not too sure why the tests fail this way.
They're meant to be running an integration test (for the most commonly failing test type) e.g. "deno_test_fail_fast" which correctly compares it's output to "deno_test_fail_fast.out" but the output is from "deno_test" so it fails
I've had cases where I run the exact same nix & the tests build and pass the 2nd time so (IMO) it's highly likely there's something wrong with the deno tests & because of this temperamental nature of the issue it's a nightmare to reproduce.

This is the block of code responsible for the most failures:
https://github.com/denoland/deno/blob/master/cli/tests/integration_tests.rs#L2837-L2906

In one of my PRs I'm adding some logging for `args` and `test_dir` to help with the debugging:
https://github.com/denoland/deno/blob/master/cli/tests/integration_tests.rs#L2854-L2855
But if it's some kind of weird parallel stdout thingie where stdout from one test endup in another it wont help much.
Also it's supprising this kind of collision style issue doesn't show up more regularly in their CI. Maybe the CI is just running less parallel threads???

---

I like the tests running because it's fun & helps check for f-ups etc but should we turn the checks off for now until we get a handle on this?
Would love to hear your thoughts
