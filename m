From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Tue, 10 Feb 2015 10:00:34 +0000
Message-ID: <6208.c73673424@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73673424
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `forwardIPv6Ports` allow forwarding local IPv4 ports to an IPv6 address?

It's not the case currently; ip6tables don't support DNAT on an IPv4 address, we need to use iptables for this. However you're right, the configuration on Nix side could be unified, we just need to figure out whether the destination is an IPv4 or IPv6 address and call either ip6tables or iptables.

I see two solutions for this: `iptables $args || ip6tables $args`; if iptables fails, it's probably because it didn't understood the IPv6 address, so try with ip6tables. Don't looks really neat, but it could work. Another solution is to try to determine ourselves if the destination is IPv6 or IPv4, for exemple by counting the `:` occurrences (`<= 1` means IPv4, otherwise IPv6), and call ip6tables or iptables accordingly.

---

Also it looks like [ip6tables don't support port forwarding on an IPv4 address (NAT64)](http://serverfault.com/questions/276515/use-iptables-to-forward-ipv6-to-ipv4) which would allow me to stick to IPv4 for internal addresses (I even tried unsuccessfully with `::ffff:10.11.12.13` which is the IPv6 representation of the `10.11.12.13` IPv4 but I just get a "destination unreachable"). I could use socat for this, or try [Linux implementations of NAT64](http://en.wikipedia.org/wiki/NAT64#Implementations) but that's not the point of this PR, and I find these solutions overly complex so I'd rather expose the containers directly and setup DNS entries, or stick to IPv6 NAT that requires me to have an IPv6 inside containers too.

Thank you all for the feedback.
