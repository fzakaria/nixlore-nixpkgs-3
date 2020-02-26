From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Wed, 26 Feb 2020 20:36:31 +0000
Message-ID: <79174.c591630626@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-591630626
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is that the test system doesn't truly isolate tests. Specifically, the `Main` module space is shared by the test running system and the tests themselves. This has bad effects in the `REPL` module which has several implicit and explicit references to `Main`.

What is screwing up this particular test is that `test/runtests.jl` imports `REPL` to get `REPL.Terminal`. This adds the module `REPL` to the `Main` namespace and causes the `using REP` completion test in `stdlib/REPL/test/replcompletions.jl` to return the module `REPL` brought into scope by the test runner in addition to the expected package `REPL`.

I tried to see if this issue could be worked around by wrapping `replcompletions.jl` in a `module Main` statement to hide the global one. While it did resolve this issue, it causes a few of the other later tests to stop working for reasons I haven't fully figured out. My wild guess would be that it might have to do with my `Main` not having the magic global `Main` export everything automatically property.

A horrible hack to resolve the issue is to just change `import REPL` in `test/runtests.jl` to `import REPL.Terminal` and all `REPL.Terminal.` call prefixes to just `Terminal.` I only mention this to prove the point though, not to suggest it be done.
