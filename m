From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Wed, 27 Jan 2021 19:05:37 +0000
Message-ID: <81172.c768505563@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-768505563
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd feel much more comfortable if we had a VM test that ensures the `IPForwarding=yes` parts in networkd still work after this.

Pretty sure that it will work even without `systemd` upgrade, but there might be conflicts with `nft` backend.
Do you have some example configuration with `IPForwarding=yes`? `networking.nat.enable` can't use `networkd` AFAIK.
