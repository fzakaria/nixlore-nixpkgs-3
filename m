From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 13:59:22 +0000
Message-ID: <609195.c8255968598@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8255968598
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (Re-hashing what @Frontear says but more directly as an actionable to move on here.)
> > Independently of the topic of what is a core package, I feel like @domenkozar wants to know when his package breaks and be able to respond quickly to repair it. Channel blocker allow to ensure that people upgrading will never have the channel blocked software not build or work, as an alternative, you can still be informed of Hydra failures and react in the moment where Hydra fails to build the software for the first time ("shortly" before the channel advances if there's no channel blocker) which gives you enough time to react and fix the software.
> > Would that compromise be acceptable for your needs, @domenkozar ? If so, can we transform this problem into how do we get you (but any contributor really) a way to be notified of Hydra failures on packages you care about?
> 
> It's possible to have infrastructure that:
> 
> 1. does not ship a broken package part of release channel that is considered important
> 2. ship security upgrades

Sure but you are not replying to my question. It seems to me that you care about your users not having broken devenv when they upgrade, waiting for the channel blocker signal is the wrong moment to fix this because it's effectively already broken at the moment where we want to push an upgrade.

Wouldn't it make sense for you to learn about this earlier so that once the channel advance happens, well, you are not a blocker and you never ship broken things?

By design, this is superior than having devenv be a channel blocker because devenv is unbroken before channel blocking. You demonstrated that you are fast and responsive, hence, I don't think devenv will ever be broken after channel upgrades.

If your position is still that you want this to be a channel broker, we will have to finish the definition work of what is a package eligible for channel blocking and it may be that devenv can join it. I just imagine that it would be nice to have a solution that is not blocked on another team's work.

If you would rather pursue the other solution, this simplifies the whole conversation.

Please let us know your final decision so we know how to proceed on our side.
