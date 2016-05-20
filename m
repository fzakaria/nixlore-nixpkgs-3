From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: tiny cleanups
Date: Fri, 20 May 2016 06:48:48 +0000
Message-ID: <15560.c220530536@nixpkgs.nixlore.dev>
In-Reply-To: <15560@nixpkgs.nixlore.dev>
References: <15560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15560#issuecomment-220530536
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, I think its okay to not support the full range of values the underlying daemon accepts, as long as this is clearly communicated and/or invalid states are eliminated via asserts. I wonder whether the interface is too crude, though.

Primarily, it's unclear to me how these options interact with the corresponding services NixOS provides. Like, if I use both the NixOS dnsmasq service and set `dns = "dnsmasq"`, what does that mean? Will NetworkManager spawn its own processes or what?

As a prospective user, I'd care more about features than implementations; without knowing what each does, the choice between `dnsmasq` and `unbound` or `dhclient` and `dhcpcd` becomes quite meaningless, IMO.

Anyway, it'd be better to get some feedback from actual users of NetworkManager ... maybe all this makes perfect sense, but it really doesn't to me.
