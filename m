From: "lafka" <lafka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for bridged networks in `nixos-container`
Date: Mon, 19 Jan 2015 23:05:50 +0000
Message-ID: <5857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5857
X-GitHub-Login: lafka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like for the containers to add themselves to the bridge on the host to ease network configuration by allowing guests to receive their address from DHCP. `systemd-nspawn` has support for this so it should not be difficult to get a simple hack working. 

My initial plan is to:
1. add an option `containers.*.bridge :: iface()`
2. strip away LOCAL_ADDRESS/HOST_ADDRESS from `container-init`
3. enable DHCP in the container to get address from outside

On the other hand it might be a idea to adapt the container network spec to support more options. I could implement this but first I would like some feedback if this is useful and wanted by the community, pointers on how the actual config should look like.

At the moment I'v looked at adding a `containers.*.networking` option. The spec for that would be roughly:

```
*.networking.type :: Enum "bridge" | "host" | "nat" | "macvlan" | "none" (default: "none")
*.networking.bridge :: iface() when type := "bridge"
*.networking.hostIface :: iface() when type := "host"
*.networking.macvlans :: [iface()] when type := "macvlan"
*.networking.containerAddress :: (optional) ipv4() | ipv6() | dhcp | None (default: None)
*.networking.hostAddress :: (optional) ipv4() | ipv6() | None (default: none) - for providing unique an alias on host interface????
```

This will be implemented with a fallback to the containers root level argument for containerAddress (called localAddress in todays config)  and hostAddress.

I'm uncertain on the exact details of all of the different options but I'l try to summarize (please correct me if I'm wrong)
- `bridge` - will create a tun/tap pair. One nic will be added to `bridge` on the host and the other will become the nic in the container
- `host` - the container will bind directly to the host nic specified by `hostIface`
- `nat` - Creates an isolated network with tun/tap devices and uses iptables to bridge the connection
- `macvlans` - adds a mac alias to one or more existing interfaces that will be routed to a veth in the container
- `none` - there will be no networking

What are you guys thinking? Is there a already some plan for this? Is this something for NixOS  or should I aim for a simple hack to fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5857
