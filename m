From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 19 Jan 2015 10:19:00 +0000
Message-ID: <5832.c70471743@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70471743
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you don't need systemd-networkd for this.

there are very fine-grained units available to `depend`/`after` on.
There's `network-addresses-[interfacename].service` which completes once the interface is up and has an address. If you just want to wait for all interfaces to be up (and configured), there's `network-interfaces.target`. On top of that there's `network-setup.target` which performs some additional setup like setting routes/gateway/dns, which are not immediately needed for running services like nginx. And finally there's network.target, which only finishes when every networking part has successfully started.

The problem with all the above is the fact that this only works for interfaces that have a static configuration. The rest is managed through `dhcpcd`, which - by default - works for all unconfigured interfaces and just forks immediately on startup (which to systemd means it's ready/done). There's a `-w` option which we don't use, which would wait for an ip address to be assigned first before forking. 

This sounds like a nice default, but unfortunately we have a bit too much requiring/depending on `network.target` currently. Using `-w` would mean that on a laptop without network (for example when working in public transport), you wouldn't be able to boot to graphical login, as `graphical.target` requires `multi-user.target`, while `network.target` needs to complete _before_ it. With `dhcpcd` waiting for an ip address before forking, this will take until it gives up (30 seconds timeout). 

Basically our current dependencies are a bit messy. I don't think a multi-user (or graphical) environment really needs a (non-local) ip address so some discussion about our defaults might be useful. In the mean time, having `-w` available as an option would be nice though.

A complication is that we use 1 dhcpcd to handle all interfaces. Configured like this, dhcpcd will always fork (on success, but also on timeout), so there's no way for systemd (and depending services) to know if an interface is up now (apart from putting small tasks after dhcpcd to check and fail). When using a one-dhcpcd-instance-per-interface setup, this will improve (dhcpcd will fail on timeout and only fork on success), but such a setup implies explicitly mentioning all (dhcp) interfaces in configuration.nix, which is hard to do with the new dynamic interface-names and even without that, it's impossible to have a good default (`eth0` won't cut it for laptops which mainly use wireless). Another problem with 1-dhcpcd-per-interface is that there should be a retry-strategy. Our current (1 instance per system) dhcpcd will hang on listening for "link available" messages from the network card and retry. That behaviour is not available with a 1-dhcp-per-interface setup.

dhcpcd does provide hooks to notify the system when a lease is received (or an interface disconnects), but there aren't really good ways to hook these into systemd. Of course you can call `systemctl start [some-task]` in there, but that's a bit backwards (pushing instead of pulling). Probably we _can_ have a task create/destroy some directory (per interface) below `/run`. As systemd is capable of efficiently monitoring for paths/directories to become available, and having other units depend on that, these hooks can be made into (pull-based) triggers. A possible solution would be to write such a hook and add some nixos option `networking.required-dhcp-interfaces` that would make `network.target` depend on such files/directories. That way we can handle dhcp interfaces the same as static ones and properly wait/depend on them to come up.

All in all, I think we should redesign our dependency-graph a bit to properly support services on dhcp interfaces without getting 30sec+ wait times on boot if no cable is plugged.
