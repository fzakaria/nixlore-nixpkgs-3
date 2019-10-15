From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] significantly reduce size of bootstrap gcc and binutils
Date: Tue, 15 Oct 2019 03:53:00 +0000
Message-ID: <36383.c542024459@nixpkgs.nixlore.dev>
In-Reply-To: <36383@nixpkgs.nixlore.dev>
References: <36383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36383#issuecomment-542024459
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill nobody asked, so let me try: why? If this is only used for bootrstrap, why care then?
> 
> If this is for cases, when some new platform has to be boostrapped on an embedded device, then we can use cross tools on a powerful machine for this (and copy closure thereafter), right?

Thank you, this is a good question that slightly caught me off-guard.  Which is good :+1:.  Here's a few reasons I came up with:

* Any change to any package used during "bootstrap" requires building from base bootstrap-- which currently is around 4 "stages" before rid of the beginning seed.
* There are significant amount of folks building w/o trusting NixOS's binary cache (it would appear), and this is relevant to all of them
* Bloat is bad no matter where it is found
* The size increase addressed here happened after last time $NIXOS_BUILD_ORACLE built, years ago, the bootstrap tarballs commonly used.  This PR fixes regressions introduced since then so any newly generated bootstrap (for trust or functionality reasons) doesn't require 2x the bits.
* Bootstrap bits are trusted bits, fewer the better
* Bootstrap bits (compressed) require longer to fetch and cost more to host, fewer the better

That's what I have now, anyone care to add or comment? (yes please)
