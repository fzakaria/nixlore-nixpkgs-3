From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Thu, 13 Oct 2016 05:46:23 +0000
Message-ID: <19504.c253419955@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253419955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the NixOS firewall will block all ports by default,

That is the behaviour I expect.

> except for port 22 if openssh is enabled.

I put port 22 explicitly into my firewall config.  IMHO no service
should enable this itself so I don't really like this.

> Why does this special behavior apply only to ssh? It would be very
> nice if we could create an option for the firewall that would allow
> services to automatically allow traffic to their specified ports.
> 
> This will smooth out a pretty big pain point, because while blocking all traffic
> by default is good security practice it can be really disorienting for users.
> NixOS declarative nature means we know which services are enabled and on which
> ports they should be listening. This means the firewall can automatically listen
> only on ports with configured services.
> 
> This would require all services that listen on ports to support this, but I think
> it would be a phenomenal idea that would make it way easier for people to get
> started with NixOS.

You could as well get the same effect by turning the firewall off.
