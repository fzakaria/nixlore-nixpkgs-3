From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] systemd-networkd-wait-online.service fails with bridge interfaces configured
Date: Sun, 09 Dec 2018 21:25:51 +0000
Message-ID: <30904.c445573107@nixpkgs.nixlore.dev>
In-Reply-To: <30904@nixpkgs.nixlore.dev>
References: <30904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30904#issuecomment-445573107
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this will only work by disabling IPv6 on the machine in question, something I don't want to do anymore in 2018 ;-)

`IPv6AcceptRA` and `LinkLocalAddressing` being the two components triggering the interface to not become "configured" in networkd is interesting - I would have assumed eth0 with a vlan child interface would also not become "configured", as networkd would wait for a DHCP lease on eth0…
