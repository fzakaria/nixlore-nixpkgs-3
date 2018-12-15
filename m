From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sat, 15 Dec 2018 22:28:22 +0000
Message-ID: <52255.c447602333@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447602333
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just learned from @bgamari of a new [GHC bug](https://ghc.haskell.org/trac/ghc/ticket/15960) that shows that `-g` can actually change the generated code and thus potentially make things slower:

> that being said, I do know that currently enabling -g *does* change compilation
> I'm pretty sure that the change doesn't compromise correctness but it's not clear to me whether it affects performance
> https://ghc.haskell.org/trac/ghc/ticket/15960
> I have not investigated further
> but the reduction in the join point count is concerning
> and I have fixed cases in the past where source notes definitely inhibited optimisation

In the face of this, I'll change this to `enableDwarf = false` by default until the bug is fixed upstream.

But I'd really like to have this built by Hydra as well.

Can anybody instruct me how to achive that?
