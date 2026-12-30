From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 22:06:58 +0000
Message-ID: <609195.c8236126371@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8236126371
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Re-hashing what @Frontear says but more directly as an actionable to move on here.)
> 
> Independently of the topic of what is a core package, I feel like @domenkozar wants to know when his package breaks and be able to respond quickly to repair it. Channel blocker allow to ensure that people upgrading will never have the channel blocked software not build or work, as an alternative, you can still be informed of Hydra failures and react in the moment where Hydra fails to build the software for the first time ("shortly" before the channel advances if there's no channel blocker) which gives you enough time to react and fix the software.
> 
> Would that compromise be acceptable for your needs, @domenkozar ? If so, can we transform this problem into how do we get you (but any contributor really) a way to be notified of Hydra failures on packages you care about?

It's possible to have infrastructure that:

1) does not ship a broken package part of release channel that is considered important
2) ship security upgrades
