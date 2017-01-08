From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: Add fedoraproject mirror.
Date: Sun, 08 Jan 2017 15:36:06 +0000
Message-ID: <21752.c271158246@nixpkgs.nixlore.dev>
In-Reply-To: <21752@nixpkgs.nixlore.dev>
References: <21752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21752#issuecomment-271158246
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis failures are:
 1. "The log length has exceeded the limit of 4 MB".
 2. "No output has been received in the last 10m0s, this potentially indicates a stalled build or something wrong with the build itself."
 3. OSError: [Errno 7] Argument list too long

1 looks like a limitation of the test system and would likely have completed otherwise. Unsure about 2 - I suspect it was just taking more time than planned for - but I don't see how this CL would have caused it.
3. looks like a genuine error on Mac OS, due to some part of the test build overloading some command invocation with more data than the OS supports.

I believe all of these are test infra flakiness and not caused by this change.
