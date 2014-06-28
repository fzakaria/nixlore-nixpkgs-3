From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default firewall drops Chromecast packets
Date: Sat, 28 Jun 2014 10:48:50 +0000
Message-ID: <3107.c47424303@nixpkgs.nixlore.dev>
In-Reply-To: <3107@nixpkgs.nixlore.dev>
References: <3107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3107#issuecomment-47424303
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. As they mention as well, a connection tracking helper would be the real solution.
Until then, it's probably best to give the chromecast a static ip address (or tell your dhcp server to do so). Then you can just use that specific address as the source address in your rule. 
Opening up to your local subnet is probably fine as well, but I would definately not open up half the udp range to the full world.
