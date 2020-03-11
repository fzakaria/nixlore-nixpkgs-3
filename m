From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release-notes: mention that dhcpcd stopped giving IPv4 addresses to bridges
Date: Wed, 11 Mar 2020 00:13:38 +0000
Message-ID: <82295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82295
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This is about an change from [upstream dhcpcd](https://roy.marples.name/archives/dhcpcd-discuss/0002621.html). It is backwards incompatible as this locked me out of my box.

> Ignore some virtual interfaces such as Tap and Bridge by default

This was my setup, when I upgraded from `nixos-19.09` to `nixos-20.03`:

```nix
{ config, pkgs, ... }:{
  networking = {
    bridges.br0 = {
      interfaces = [ "enp2s0" "enp3s0" "enp4s0" ];
    };
    interfaces = {
      br0.useDHCP = true;
      enp2s0.useDHCP = false;
      enp3s0.useDHCP = false;
      enp4s0.useDHCP = false;
    };
  };
}
```

When I rebooted the system, I noticed that `br0` doesn't get an IPv4 address anymore. The reason was, that `dhcpcd` didn't consider a bridge as an interface, that would get an address by default.

My solution was then to change my config to this:

```nix
{ config, pkgs, ... }:{
  networking = {
    bridges.br0 = {
      interfaces = [ "enp2s0" "enp3s0" "enp4s0" ];
    };
    dhcpcd.allowInterfaces = [
      "br0"
      # and all other interfaces where I had set useDHCP = true!
    ];
  };
}
```
As I explain in the commit message, I don't see an easy way to fix this edge case. The only thing that comes to my mind right now is that we could give out an error if someone wants to set `useDHCP` on a bridge?

###### Things done

Inform users of `nixos-20.03`, that their setup might break.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Pinging @edolstra @fpletz as they are the maintainer of dhcpcd.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82295
base-commit: e46f456d79eedefb8ea9884cee512766c0803fb6
