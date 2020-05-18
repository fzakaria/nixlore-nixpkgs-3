From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testing{-python}.nix: Remove log pretty-printing cruft
Date: Mon, 18 May 2020 23:42:45 +0000
Message-ID: <87191.c630491258@nixpkgs.nixlore.dev>
In-Reply-To: <87191@nixpkgs.nixlore.dev>
References: <87191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87191#issuecomment-630491258
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the *output of a test*, some kind of result, probably data *proving* the test? As @flokli says, tests don't build packages, they run tests.

Right now, we're losing the output of the tests. There isn't even a "dirty" VM image to peruse in the output. If it isn't logs, the full VM image would be something I would expect to see as the output of a test, just as I expect the output of packages to be the package.

I'm sure we'll hear "`nix log` has the log output", but this is not where I would expect to see the *output* of the test. I wouldn't necessarily think the console output would be there, but logs printed while running the test like the test harness output, should be in `nix log`. Conversely, I would expect to see no harness-specific output inside the produced output.

It may be that *"log"* is an overloaded term here, there is the log for *running the tests*, i.e. harness output, and there is the *test result log*, i.e. console output from the system.
