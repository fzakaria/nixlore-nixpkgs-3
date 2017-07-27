From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Thu, 27 Jul 2017 18:56:55 +0000
Message-ID: <18962.c318454894@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-318454894
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Thanks for the hint to just look at how it's done in `networking.dhcpcd`. 😆  I tried googling around how dhcpcd handles that in general, with not much success.

We could add something like `allowInterfaces`, which essentially would be this in the `99-main.network` file:
```
[Match]
Name = ${cfg.allowInterfaces}
```
The problem is, this `99-main` is created by the `config.networking` abstraction, so to add that, it would need a new option in the abstraction, not in systemd-networkd options. Would that be an option?

What would work is to interpret `networking.interfaces.useDHCP = false;` in the way that it just disables `99-main.network` completely, which would allow the user to provide their own instead, specifying `[Match]` like they need it. But this could impose problems with people using `networking.interfaces.useDHCP = false;` and rely on what's still configured *besides* DHCP on each interface, that is: `networking.interfaces.gateway` and `networking.inferfaces.domain`, and accepting IPv6 Router Advertisements. Assigning link-local unicast IPv6 addresses would still be done, as that's part of the kernel and not of networkd.

PR for `linkConfig.Unmanaged` option at #27695, my cjdns problems are solved with using that.
