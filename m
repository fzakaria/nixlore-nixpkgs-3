From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No IPv6 Routers available
Date: Sun, 16 Jul 2017 19:25:21 +0000
Message-ID: <27111.c315631075@nixpkgs.nixlore.dev>
In-Reply-To: <27111@nixpkgs.nixlore.dev>
References: <27111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27111#issuecomment-315631075
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand correctly that your issue is that you do not receive ip6 routers announced via DHCPv6 when you configure ip6 statically?

Or is the issue that you do not have ip6 connectivity? Your gateway is not in the same /64 as the IPs you configured. You would have to ensure the gateway is reachable (by adding a route specifying over which interface to reach it)
