From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Fri, 10 May 2019 07:03:13 +0000
Message-ID: <60166.c491180421@nixpkgs.nixlore.dev>
In-Reply-To: <60166@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#issuecomment-491180421
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the README and now I'm properly scared :)

Nothing to be really scared about, just a warning not to (mis)place any trust in the community box. I can highly recommend using it for stuff like this though! Hell, I've used it for non-aarch64-specific stuff as well just because of the oomph it has :)

> What do you all think we merge this cause it's a step in the right direction?

I'm generally in favour. My main remaining concern is whether the `*_alias` env vars are actually a documented/supported interface in autotools and if they won't break behind our backs with some new autotools release. It's not a major issue though, since that's only a hypothetical situation, we can fix it by reverting this change, and I don't think it's _that_ likely to happen.
