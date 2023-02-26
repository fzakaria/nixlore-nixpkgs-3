From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: iif/oif startup problems
Date: Sun, 26 Feb 2023 19:58:35 +0000
Message-ID: <71227.c1445452593@nixpkgs.nixlore.dev>
In-Reply-To: <71227@nixpkgs.nixlore.dev>
References: <71227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71227#issuecomment-1445452593
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a better solution would be to have 2 firewalls. 
First start a basic more restrictive firewall  before 'network-pre.target'. Optionally this could have some anti-lockout fallback rules.
After network-online or wireguard or pppoe start the real firewall and that and can use iif, oif  and ingress or flowtable.
