From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Sat, 12 May 2018 21:12:41 +0000
Message-ID: <35841.c388583237@nixpkgs.nixlore.dev>
In-Reply-To: <35841@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#issuecomment-388583237
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also bumped into the wrong DHCP options problem, and some missing fields as well while trying to mirror my setup.

I think it makes sense to split the changes proposed here into more granular commits:

 - fixing values for `DHCP`
 - adding values for `IPv6AcceptRA`, `LinkLocalAddressing` (+`IPv6Token`)
 - "disable ipv6" logic

@netixx Could you split your commit like this? This will probably make a review a bit easier, and allow to cherry-pick some of the fixes.

In addition, should probably decide on what to do with other fields and sections not currently supported by this module in the longer run.
IMHO, having all these assertions in here makes the module far more complex than it has to be.

Maybe it would even make sense to not duplicate networkd's parsing logic, or have some automated process to write these assertions, instead of manually trying to keep them in sync.
