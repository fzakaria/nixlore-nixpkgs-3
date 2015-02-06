From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support IPv6 NAT and containers
Date: Fri, 06 Feb 2015 23:12:28 +0000
Message-ID: <4917.c73330654@nixpkgs.nixlore.dev>
In-Reply-To: <4917@nixpkgs.nixlore.dev>
References: <4917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4917#issuecomment-73330654
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally fixed this issue; my `networking.firewall.extraCommands` were targeting the wrong interface and IPs, and the commands I used to route to the IPv6 container had to be ran _after_ the container virtual interface creation anyway.

I had to modify NixOS NAT and containers modules to support IPv6 so it's "properly" integrated with the system. I'm making a PR (#6208).
