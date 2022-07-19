From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Tue, 19 Jul 2022 17:07:05 +0000
Message-ID: <80984.c1189342730@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-1189342730
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Have you tried updating miniupnpd? It looks like miniupnpd has multiple backends in new versions: https://packages.debian.org/source/buster/miniupnpd https://packages.debian.org/source/bullseye/miniupnpd
> 
> Tried now, like so [35e81d9](https://github.com/NixOS/nixpkgs/commit/35e81d9138057c02c583419a00e72c529bbfcffc), but the test fails (and passes if flipping nftablesCompat) in the same manner.

I doubt it is that simple. At least miniupnpd needs to be compiled with [`--firewall=nftables`](https://salsa.debian.org/miniupnp-team/miniupnpd/-/commit/0ea6e1d12e365b3734842d78cf17d83a9b07092b?page=2#8756c63497c8dc39f7773438edf53b220c773f67_33_28). miniupnpd module probably needs an [update](https://salsa.debian.org/miniupnp-team/miniupnpd/-/commit/0ea6e1d12e365b3734842d78cf17d83a9b07092b#623cac1304deaf0c17434bae167b20e3fc409c11_0_40) too.
