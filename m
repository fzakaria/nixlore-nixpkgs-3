From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3: Fix python package not being pinned
Date: Fri, 17 Jan 2020 17:02:25 +0000
Message-ID: <77701.r344716350@nixpkgs.nixlore.dev>
In-Reply-To: <77701@nixpkgs.nixlore.dev>
References: <77701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77701#pullrequestreview-344716350
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Alan01252 thanks for your PR :)

I've added an extra commit (will be squashed before merging) that tries to get rid of some redundancy (though not all of it, atm it would also make sense to move `defaultOverrides` into `default.nix` but I'm not sure if this will always be the case). I also took care of some minor style and copy&paste issues.

I've dropped the `aiohttp` pinning as I couldn't reproduce any issues. Does your overlay also override `aiohttp` or are you using a different channel? On the most recent nixos-unstable channel I currently get the expected version:
```
$ nix-build -A python3Packages.aiohttp
/nix/store/xw8zl3qcl8zha6wi7fns5rzmz2p1mqim-python3.7-aiohttp-3.6.2
```
