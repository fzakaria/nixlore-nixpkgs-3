From: "rszibele" <rszibele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No IPv6 Routers available
Date: Sun, 20 Aug 2017 11:18:46 +0000
Message-ID: <27111.c323578705@nixpkgs.nixlore.dev>
In-Reply-To: <27111@nixpkgs.nixlore.dev>
References: <27111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27111#issuecomment-323578705
X-GitHub-Login: rszibele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb I assumed that setting the ipv6 gateway would add it to the route or be added by dhcpd, but I was wrong. Got it working my manually adding the route via. "ip -6 route add 2a02:e00:ffec::1 dev enp0s3".

For anyone else finding this through google, there's an ongoing pull request that makes routing configurable in your configuration.nix: https://github.com/NixOS/nixpkgs/pull/27688
