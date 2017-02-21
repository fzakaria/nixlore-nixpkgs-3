From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Tue, 21 Feb 2017 11:04:03 +0000
Message-ID: <22637.c281312120@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-281312120
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tohl For your first use case, I was thinking that, for example, if you have two cjdns networks configured in your machine: one like Hyperboria (e.g. called `hyper`), and another one being a private network where you know the IPv6 addresses of all the nodes in them (e.g. called `cjvpn`), then you could manually add routes for your networks with a bash script like this:

```bash
# First, delete any routes cjdns could have added automatically:
ip -6 route del fc00::/8 dev hyper || true
ip -6 route del fc00::/8 dev cjvpn || true

# Add routes to hosts in your private cjdns network:
ip -6 route add $IPV6_ADDRESS_HOST1 dev cjvpn
ip -6 route add $IPV6_ADDRESS_HOST2 dev cjvpn
(...)

# Add route for remaining cjdns IPv6 addresses over the public cjdns network:
ip -6 route add fc00::/8 dev hyper
```
(Note, I haven't tried this yet, so it's possible it may not actually work).

> So the question is, would it make sense to preserve backward
compatibility for the two different use-cases?

What do you mean by preserving backwards compatibility?
