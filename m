From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Sun, 29 Sep 2019 20:21:33 +0000
Message-ID: <68321.c536337668@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-536337668
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a resolution to the major version conflict for `websockets`: the [changes for websockets 8.x](https://websockets.readthedocs.io/en/stable/changelog.html) are actually very tame for sanic's usage, and they are already almost compatible.

So I've updated this branch with a small modification to sanic to use the 8.x websockets now in nixpkgs. (I'll also try to upstream these, so this should all be simpler in the future.) I've tested these with some apps that make heavy use of sanic websockets, and it all looks fine so far.

@jonringer I've also fixed the Darwin test issue with websockets here, but can obviously drop this if it's already covered by some other commit.

I think this resolves all the pending issues.
