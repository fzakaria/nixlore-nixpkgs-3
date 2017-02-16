From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Thu, 16 Feb 2017 07:47:51 +0000
Message-ID: <4155.c280257138@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-280257138
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a short discussion about this yesterday on the IRC channel with @cleverca22.

There are other issues here like how this would interact with `docker` or other services that dynamically create firewall rules.

AFAICS there are basically two options:

1. Just accept that IP table rules will be modified by other systems. Parse `iptables-save` and diff it with the previously saved version to see which rules were manually added. Then generate a new set of firewall rules from the configuration (and the "impure" rules) and apply it atomically. Unfortunately, this will cause a race issue between e.g. `docker` issuing new `iptables` commands and the activation of a new firewall.
2. Creating an `iptables` wrapper program.

For the `iptables` wrapper, again, there are two options:
- A thin `iptables` wrapper would just `flock()` on some file to prevent this race issue. The firewall activation script must `flock()` this as well to make it act like a mutex. Parsing would work the same as in (1).
- Creating a fat `iptables` wrapper that would manage "custom" iptables state in some `/var/run/firewall`. `flock()` is still required. There are two ways to implement this:
    1. Just add the rules to /var/run/firewall. If it's a rule that would remove or modify a chain, check which would match and remove/modify it.
    2.  Interpret the rules ourselves and store them in a database. Then generate input for `iptables-restore` from this. We might do fancy stuff like creating a `iptablesCommandFor "daemonName"`, that would allow us to track by which daemon a firewall rule was created. It even could do some form of access control to only allow a daemon to modify certain rules through the `iptables` wrapper.
