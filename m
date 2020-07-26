From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Sun, 26 Jul 2020 11:22:29 +0000
Message-ID: <81172.c663975704@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-663975704
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu just to confirm, with this PR, all the `IPMasquerade=` stuff won't work?

It should work but depending on configured nftables rules it might break.

> I'd assume we would need to fix [systemd/systemd#13307](https://github.com/systemd/systemd/issues/13307) first.

Yes, merging this might cause unexpected issues.
