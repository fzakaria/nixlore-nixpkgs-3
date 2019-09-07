From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sat, 07 Sep 2019 10:14:43 +0000
Message-ID: <57123.c529093988@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-529093988
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way you showed there, using `isPy3k` to decide where to get `self` from, is really not very good, because it's easy to make mistakes and get a bad override. Having to point out that everybody needs to remember to add some `isPy3k` boilerplate to their overrides otherwise they won't work seems like a step down. And what about package sets with 10 different versions? This doesn't scale well at all.

I'd really like for this "making `packageOverrides` work as overlays" functionality to be moved into a separate PR, it's the only change here that's rather controversial, and it can be separated cleanly from here.

Also pinging @nbp who probably has an opinion on this.
