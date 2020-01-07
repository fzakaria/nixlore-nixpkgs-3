From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undeprecate networking.useDHCP
Date: Tue, 07 Jan 2020 16:25:47 +0000
Message-ID: <75515.c571661659@nixpkgs.nixlore.dev>
In-Reply-To: <75515@nixpkgs.nixlore.dev>
References: <75515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75515#issuecomment-571661659
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are two related problems at play here.

### Networkd wants to configure all interfaces it's configured to manage

If there is no carrier or no DHCP response, the interfaces will stay in the `configuring` state and will delay `network-online.target` until either all interfaces are configured or a timeout is reached. Then `networking-online.target` fails and thus all services depending on it, even if one link has a configured and working connection.

This is not something we want to happen to new users or on NixOS upgrades that might switch to networkd by default.

Note that most other distributions I'm familiar with don't do DHCP on all interfaces by default but have their installer generate a sensible networking config by some kind of autodetection and asking the user. We're just using dhcpcd cleverly. I think this behaviour only makes sense on install mediums where one cannot assume anything of the target. But on install mediums, IMHO, we should rather let the the user just use network-manager and `nm-tui` for ad-hoc configuration.

Specifically, I think the networking configuration should rather be a conscious decision by the user. Either statically via configuration or dynamically via tools like NetworkManager. Users can still configure dhcpcd or networkd explicitly to run DHCP on whitelisted/blacklisted interfaces they deem useful for the job. I was also thinking of allowing wildcards/globs for `networking.interfaces.<ifname>` since both our DHCP clients would support it to simplify this.

There is a way though to exclude interfaces from the `network-online.target` status checks: Network units can set `RequiredForOnline=false`. But setting this for the catchall DHCP networks would also break `network-online.target` for services that really rely on a working internet connection on start.

After researching for my response here again, I noticed that `systemd-networkd-wait-online` now has an `--any` option which would result in the same behaviour we have for dhcpcd in principle. Except that if we couple static configurations with DHCP on all (other) interfaces, the one statically configured interface without a default route would activate `network-online.target` which is also not the behaviour we want, strictly speaking.

Also note that this way we have a kind of race condition with both dhcpcd and networkd anyway because acquiring an IP via DHCP on one interface does not necessarily mean we also get a default route that might come from another interface.

### How to match all "uplink" interfaces?

Matching for `en* wl* ww*` would potentially be enough, but only if predictable interface names are enabled (see `man systemd.net-naming-scheme`). If predictable interfaces names are disabled, we cannot assume anything since the interfaces names are defined by the kernel/drivers could have names like `usb0` for usb network cards.

Furthermore, udev exposes the DEVTYPE property which can be accessed via networkd units for matching via `Type=`. This would be ideal because we could match for ethernet and wifi cards individually. After looking at some hardware, this property is unfortunately not set on some hardware even though the interface is from a physical network card. Not sure if this is a kernel, driver or udev problem.

But: Even though we might have a sensible selector that works with predictable interface names enabled, we have not yet solved the first problem.

### Conclusion

It was more sensible for us to remove `networking.useDHCP` because we aren't sure how to implement a correct solution in networkd via either config or code. Moreover, though our current implementation with dhcpcd is working well for most cases, it is also a source of trouble for others, and it has bugs. And it is enabled by default!

@bjornfor Does this explain our rationale in a way that makes sense to you? What do you think?
