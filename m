From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sun, 05 Nov 2017 10:48:46 +0000
Message-ID: <30459.c341963927@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-341963927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is probably different, given that restarting the service later fixes the problem.  @sjau: what's your DNS setup?  On the client you get all servers from DHCP only?  DHCP is served by Turris Omnia router and these three addresses belong to it?

Assuming the name is `servi.home.sjau.ch.`, I suspect there might be a problem if IPv6 gets up sooner than IPv4, because that particular name has no AAAA record...
