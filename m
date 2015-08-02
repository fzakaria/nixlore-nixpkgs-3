From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sun, 02 Aug 2015 11:40:18 +0000
Message-ID: <9081.c127018446@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-127018446
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://en.wikipedia.org/wiki/Path_MTU_Discovery#Problems

It seems like someone is blocking Path MTU Discovery. Ping messages bigger than 1448 don't seem to work.

```
> ping -n -M do -s 1448 cache.nixos.org
PING d3m36hgdyp4koz.cloudfront.net (54.230.60.122) 1448(1476) bytes of data.
1456 bytes from 54.230.60.122: icmp_seq=1 ttl=55 time=31.1 ms
1456 bytes from 54.230.60.122: icmp_seq=2 ttl=55 time=30.2 ms
> ping -n -M do -s 1449 cache.nixos.org
...
```
