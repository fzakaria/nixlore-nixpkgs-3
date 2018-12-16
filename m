From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 16 Dec 2018 01:45:10 +0000
Message-ID: <52255.c447611164@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447611164
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error

@bgamari said:

> IIRC it's a binutils bug
> but we worked around it in 8.4.3
> indeed it looks like it's fixed upstream: https://sourceware.org/bugzilla/show_bug.cgi?id=23040
> but the fix hasn't made it into a release yet

nh2:

> ah. Does "worked around" mean "in the GHC tree"? If yes, I could just skip building dwarf for 8.2.2

@bgamari:

> yes
> as of 8.4.3 we produce assembler that binutils will accept despite the bug

I think the issue is https://ghc.haskell.org/trac/ghc/ticket/15068
