From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Tue, 23 Apr 2019 14:06:24 +0000
Message-ID: <59372.c485818022@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-485818022
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It did get stuck on one update for a while, though I think that could happen before too.

Do you mean that only single update script was running at the time? I guess we could have the threads waiting for their worktree lock to be released but that should not take a long time.

The context manager cleans worktrees once it finishes and should do the same even when exception occurs. But maybe exceptions triggered by signals are somewhat different, especially with regards to threads.

Maybe we need to handle the signals separately: https://stackoverflow.com/questions/18499497/how-to-process-sigterm-signal-gracefully

Or we could even use asyncio instead of threads. The main benefit is that unlike threads, the [subprocesses](https://docs.python.org/3/library/asyncio-subprocess.html#asyncio.asyncio.subprocess.Process) can be stopped easily. Perhaps we could even have a [pool](https://pypi.org/project/asyncio-pool/) of worktrees, simplifying the code even more. https://stackoverflow.com/questions/41677434/how-to-make-a-asyncio-pool-cancelable

This series offers a nice description of how python does these things: https://pymotw.com/3/concurrency.html
