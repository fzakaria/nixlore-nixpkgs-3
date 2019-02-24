From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing IPv6 privacy extensions for undeclared interfaces
Date: Sun, 24 Feb 2019 17:07:56 +0000
Message-ID: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I recognized that my laptop does not prefer temporary IPv6 addresses despite it being the [default](https://nixos.org/nixos/options.html#networking.interfaces.%3Cname%3F%3E.prefertempaddress).

As I found out with `nixos-option`, `networking.interfaces.wlp3s0.preferTempAddress` is only set to true if there is any mention of the attrs such as `networking.interfaces.wlp3s0.name = "wlp3s0"`. Otherwise it is "missing":
```terminal
# This is also the case for the 'implicit' test case described below.
$ nixos-option networking.interfaces.wlp3s0.preferTempAddress
Value:
error: attribute 'wlp3s0' missing

Default:
true
...
```
As I had no mention of the `wlp3s0` interface in my config, it was left without IPv6 Privacy Extensions being enabled, which I find to be a bit unintuitive.

I could imagine that this is not easy to fix as NixOS can't know about undeclared networking interfaces at evaluation time, but maybe there could be a clever explanation of it in the manual? Or maybe `hardware-config.nix` should contain declarations for all networking interfaces found at generation time? Or we set `net/ipv6/conf/all/use_tempaddr=2`?

Pinging @rnhmjoj, as they introduced the feature in https://github.com/NixOS/nixpkgs/pull/34492.

### Steps to reproduce

Run these tests, observe the last one failing:
```nix
with import <nixpkgs> {};
lib.mapAttrsToList
  (name: module:
    import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...}:{
      name = "ipv6-use-tempaddr-${name}";
      nodes.machine = module;
      testScript = ''
        $machine->waitForUnit("network.target");
        $machine->succeed("ip addr show dev eth0");
        # this should work, as use_tempaddr is the default
        $machine->succeed("sysctl --values net/ipv6/conf/eth0/use_tempaddr | grep -F '2'");
      '';
    })
  )
  {

    # this works
    explicit = ({ config, pkgs, lib, ... }:{
        networking.interfaces.eth0.preferTempAddress = true;
      });

    # this works also, despite the option being not eplicitly set
    implicitWithDefinedAttribute = ({ config, pkgs, lib, ... }:{
        networking.interfaces.eth0.name = "eth0";
      });

    # this works not :(
    implicit = ({ config, pkgs, lib, ... }:{
      });

  }
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.101, NixOS, 18.09 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(justin): `"nixos-hardware, nixos-unstable-19.03pre166449.be445a9074f, nixos-18.03-18.03.133311.5d19e3e78fb"`
 - channels(root): `"nixos-hardware"`
 - nixpkgs: `/home/justin/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56306
