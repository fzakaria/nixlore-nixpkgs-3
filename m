From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Fri, 01 Jan 2027 03:15:46 +0000
Message-ID: <69414.c8271899222@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-8271899222
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy new year to you too...

As the person mostly responsible for getting RFC108 where it is today, I don't really need an AI summary to misidentify a bunch of legacy container behavior issues and complain about incomplete POCs.

If you want to use RFC108 containers today, you can. As of 2 months ago the components needed to make them work are in master, and you can add m1cr0man/python-nixos-nspawn to your config and choose between imperative or declarative containers as you wish. The project has its own docs wiki too which I'd be happy to hear (human) feedback on. It also has a lot of the things your summary is demanding. 

That flake repo exists because it has been excruciatingly slow to make way with even the basic changes to switch-to-configuration over the years since I adopted it. To be perfectly honest, I agree that rfc108 should supersede the current nixos containers but I've lost so much motivation and time to make that happen. With a flake repo, it's not blocked by reviews in this repo to make things available to interested parties. 

One thing I would like to do at a minimum is move my repo into nixos-community, to sort of make it an "official" option for RFC108. Ideally it goes into master in some capacity and the old container system is replaced. I haven't done any eval of what it would take to replace the old system entirely, but it will be messy due to the new schemas and structure.
