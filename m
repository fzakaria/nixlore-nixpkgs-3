From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update to 19.09 breaks nixos-container with openvpn
Date: Sat, 12 Oct 2019 01:45:48 +0000
Message-ID: <71012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71012
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I update my system to 19.09 from 19.03 it upgrades also my declarative container and breaks it:

> container transm[881]: (This warning is only shown for the first unit using IP firewalling.)
> cgroup compatibility translation between legacy and unified hierarchy settings activated. See cgroup-compat debug messages for details.

The container is up but the connection to openvpn is not coming up inside the container.

**To Reproduce**
```
containers.transm = {
  autoStart = true;
    enableTun = true;
    privateNetwork = true;
    hostAddress = "192.168.10.10";
    localAddress = "192.168.10.11";
 config =
    { config, pkgs, ... }:
    {
...
   services.openvpn.servers.client = {
        config = ''
          client
          dev tun
          proto udp
...
 '';
        up = "echo nameserver $nameserver | ''${pkgs.openresolv}/sbin/resolvconf -m 0 -a $dev";
        down = "''${pkgs.openresolv}/sbin/resolvconf -d $dev";
      };
}
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.741.dbad7c7d59f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.741.dbad7c7d59f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71012
