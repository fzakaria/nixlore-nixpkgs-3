From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Mon, 16 Sep 2019 14:17:10 +0000
Message-ID: <66496.c531797669@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531797669
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq 
> @srhb, can you explain the reasoning behind your opposition some more?

I'm mostly worried about adding complexity that we can't easily bail out on currently. I would prefer that we crystallize a plan that takes into account the module as well as the packages. Right now, it seems several people are working on various proposals and PRs for kubernetes, and I would like to try and ensure that everything fits together very well, not just for a few releases, but hopefully for longer. I'm also not very fond of promoting kops to some sort of special truth for the nixpkgs ecosystem. It's not a big deal, but mostly just trying to gate everything with disclaimers that things might be changing soon.

That said, I'm not *strongly* opposed to having multiple versions in nixpkgs -- at least not as strongly opposed as trying to make the module support several versions. I will not attempt to block your efforts here, but I do care that we take special care to ensure the module in whatever shape or form we decide upon in the coming months, is very well supported by the kubernetes package(s) in nixpkgs proper. :-)
