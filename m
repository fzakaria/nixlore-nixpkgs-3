From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 08 Aug 2016 17:19:33 +0000
Message-ID: <17501.c238306464@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-238306464
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I wrote, it doesn't; nix clears the bit at the end of build anyway.

Ah, interesting. Is it an error in `util-linux`s Makefile/builder, then? Or, at least, something that needs to be fixed in the package?

> BTW, you should be able to avoid such problems by using our binaries from Hydra (typically just by following a channel).

Well, heh, I don't deliberately not use Hydra's output! I just hit the Go button and it builds what it builds. I guess some aspect of my configuration is forcing it to build this package locally. I was actually assuming it was my using `grsecurity` that did it, but since you're asking, maybe it's something else instead...

Is there an easy way to figure out what's caused by what?
