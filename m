From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Fri, 10 Feb 2017 18:33:29 +0000
Message-ID: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are two big changes to the `cjdns` module:
1. Allow the definition of multiple UDP and ETH interfaces.
2. Allow the definition of multiple cjdns networks.

Both are breaking changes to existing `cjdns` configurations, and that's why I'm grouping both changes in the same PR (so that, if we go ahead with breaking configurations, we don't break them more often than necessary).

If you prefer, I can separate them into 2 separate PRs, instead of 2 separate commits in the same PR.

Both commit messages follow:

##### Accept multiple UDP and ETH interfaces

This can be useful for UDP interfaces if you want to listen on multiple
UDP ports, for example, if you want to have redundant paths to a node,
e.g. so that you are more likely to be able to bypass firewalls.

It is also useful for ethernet interfaces because if you have set
`bind = "all"` and `beacon = 0` in your ETHInterface, then (presumably
due to a bug) cjdns won't try to connect to any nodes.

In this case, you may want to define two separate ETHInterfaces, for
example, one binding to your actual ethernet device, and another one
binding to your wifi device.

**WARNING:** This is a breaking change for anyone who uses cjdns, since
UDPInterface is renamed to UDPInterfaces and it is now a list (same for
ETHInterface).

##### Allow multiple cjdns networks to coexist

This is useful in case you wish to be connected to one or more private
cjdns networks, and/or also be connected to a public network (e.g.
Hyperboria).

Each network will have a name assigned to it, and the TUN network
interface will be set to the name of the cjdns network (instead of being
named `tun0` or whatever number is available). This allows the interface
names to be predictable and easy to tell which one belongs to which
network, which facilitates firewall configuration.

The cjdns files that were automatically created with the secret keys
and the public parameters (`/etc/cjdns.keys` and `/etc/cjdns.public`) will
now be called `/etc/cjdns-<name>.keys` and `/etc/cjdns-<name>.public`.

**WARNING:** This is a breaking change for anyone who uses cjdns, since
cjdns networks now must be under an attribute name (which defines the
cjdns network name). For example, whereas before you had a cjdns network
defined liked this:
```
services.cjdns = {
  enable = true;
  UDPInterface = { ... };
};
```
... you must now define it like this:
```
services.cjdns.networks = {
  mynet = {
    enable = true;
    UDPInterfaces = [ {
      ...
    } ];
  };
};
```
... where `mynet` is some name you must assign to your cjdns network
(note that the name will also be used to name the network interface,
replacing the generic name `tun0`).

Also, you must copy your existing `/etc/cjdns.keys` and
`/etc/cjdns.public` files to `/etc/cjdns-mynet.keys` and
`/etc/cjdns-mynet.public`, respectively (replace `mynet` by your network
name), so that you can keep the same IPv6 address and private/public keys
you were using before.

Fixes #21813

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22637
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
