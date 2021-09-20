From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 20 Sep 2021 13:30:14 +0000
Message-ID: <41340.c922930003@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-922930003
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try to deduplicate it

The best way to deduplicate flags is to not generate them as duplicates in the first place, like I did to some extent in Cabal in e.g. https://github.com/haskell/cabal/pull/5356

It's my understanding that deduplicating `-L` path flags could be done even before the GCC invocation without impact, while passing duplicated `-l` flags might have actual real-world use cases (but `-l` flags are typically short).

I also think the overall best way to fix this would be to do a fundraising with companies that suffer from this, so that we can have somebody fix the plumbing of arguments inside GCC to not have this limit. I suspect this could be done within a few tens of hours by somebody reasonably acquainted with the GCC code base.
