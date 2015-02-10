From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Tue, 10 Feb 2015 23:02:21 +0000
Message-ID: <6208.c73803276@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73803276
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I amended the "IPv6 NAT" commit to make it optional (and disabled by default), and unify `forwardIPv6Ports` and `forwardPorts` (now we can pass IPv6 destinations to `forwardPorts` if `networking.nat.enableIPv6` is true, it will figure out which ones to pass to iptables or ip6tables).

Also I refactored the code with `mk*` functions to avoid copy/paste; these functions takes `iptables` as parameter (either the string `iptables` or `ip6tables`), and any other parameters that might be different between IPv4 and IPv6.

---

I also tried to setup a public IPv6 inside the container, but I don't know how to do with this virtual ethernet device. Whatever I try, I can't get the container to speak with the outside world without doing NAT. Any idea (maybe @bluescreen303)?
