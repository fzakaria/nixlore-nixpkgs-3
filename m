From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Mon, 05 Oct 2015 17:16:49 +0000
Message-ID: <10101.c145602870@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-145602870
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The isc dhcpd at least is not affected but dnsmasq and radvd are. Another issue is the raw table not being flushed and not logging to the rejected packet log. I'm not sure we checked this on a non bridge interface and won't manage to do so today.
