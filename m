From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: default of IsolateClientAddr in SocksPort was inverted
Date: Thu, 24 Aug 2017 13:08:25 +0000
Message-ID: <28522.c324629700@nixpkgs.nixlore.dev>
In-Reply-To: <28522@nixpkgs.nixlore.dev>
References: <28522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28522#issuecomment-324629700
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Joachim F." <notifications@github.com> writes:

> @oxij sounds right.  At first glance I didn't realize this pr replaced one option with another ... so the point of this PR is not to remove client isolation per se, but to fix a mistake on the assumption that the faster variant was supposed to disable client isolation to begin with. That's how I read it, anyway.

AFAIK since tor uses simple SOCKS for most things (unlike i2p which has
SAM) it can't distinguish between different processes on the same
machine unless they provide different SOCKS auth (see IsolateSOCKSAuth
flag in the man). Which is why you can't configure it to isolate
different processes from each other by default.

That is a pity. So current default NixOS config tries to fix that as
much as possible by isolating streams if they connect to different
destinations. [1] Not ideal: different processes can get a single exit
if they ask for the same destination host, but better than nothing. A
very healthy level of paranoia, IMHO.

Current config has a clear use case: browser goes to `*Faster`,
`torsocks` and whatever else uses tor SOCKS goes to the default port and
gets isolated as much as possible by default.

If you want to completely isolate some process with tor you should
configure it to provide some unique SOCKS auth to tor.

I agree that the doc strings can be clearer on all of that. But it seems
to me that the `man tor` is the culprit here.

I disagree that `IsolateDestAddr` should be removed because of the above
(assuming my mental model of tor is correct).

I don't understand why `NoIsolateClientAddr` should be set by default.
What is the intended use case? A whole LAN using a single exit node or
what?

[1] Actually, its just struck me: why can't we just generate a random
SOCKS auth in our `torsocks` wrapper on every invocation? Sure, its
going to be ugly, as it would have to generate torsocks.conf files on
the fly, but why not?
