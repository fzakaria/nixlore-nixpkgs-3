From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: ICMPv6: RA: ndisc_router_discovery failed to add default route
Date: Fri, 29 May 2020 14:18:49 +0000
Message-ID: <89025.c635997470@nixpkgs.nixlore.dev>
In-Reply-To: <89025@nixpkgs.nixlore.dev>
References: <89025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89025#issuecomment-635997470
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really - routers can still send RAs with prefix(es) not covered in the config, not send a default router, or send [more specific routes than the default router](https://tools.ietf.org/html/rfc4191).

It's probably fine to acknowledge the warning, or disable receiving RAs in your local config, if you explicitly want to configure it statically and know your setup, but we shouldn't default to disable receiving RAs on the distro level.
