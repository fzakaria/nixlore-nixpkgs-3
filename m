From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: create virtual ip
Date: Mon, 09 Nov 2015 00:30:22 +0000
Message-ID: <10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10909
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i want to create a virtual interface, debian equivalent would be:
```
auto eth0:1
 iface eth0:1 inet static
 address 10.0.0.5
```
the `nixos-rebuild switch` works with this configuration.nix, no syntax error, but `ifconfig` don't show the second interface.
```
networking.interfaces = { 
  eth0.ip4 = [ { address = "10.0.0.13"; prefixLength = 24; } ];
  "eth0:1".ip4 = [ { address = "10.0.0.5"; prefixLength = 24; } ];
};
```
i tried with the `virtual` option but i think that is something different:
```
networking.interfaces = { 
  eth0.ip4 = [ { address = "10.0.0.13"; prefixLength = 24; } ];
  "eth0:1" = {
    ip4 = [ { address = "10.0.0.5"; prefixLength = 24; } ];
    virtual = true;
    virtualType = "tun";
  };
};
```
```
starting the following units: network-addresses-eth0.service, systemd-modules-load.service
warning: the following units failed: eth0:1-netdev.service

● eth0:1-netdev.service - Virtual Network Interface eth0:1
   Loaded: loaded (/nix/store/2npfn9nh1f82xr2qvhsyvqbggag6aasy-unit-eth0-1-netdev.service/eth0:1-netdev.service)
   Active: failed (Result: exit-code) since Mo 2015-11-09 01:45:34 CET; 1min 30s ago
  Process: 5704 ExecStart=/nix/store/g3q774xh9qdrwabzz52ngl3yb10aviqi-unit-script/bin/eth0:1-netdev-start (code=exited, status=1/FAILURE)
 Main PID: 5704 (code=exited, status=1/FAILURE)

Nov 09 01:45:34 cg-gw eth0:1-netdev-start[5704]: ioctl(TUNSETIFF): Invalid argument
Nov 09 01:45:34 cg-gw systemd[1]: eth0:1-netdev.service: main process exited, code=exited, status=1/FAILURE
Nov 09 01:45:34 cg-gw systemd[1]: Failed to start Virtual Network Interface eth0:1.
Nov 09 01:45:34 cg-gw systemd[1]: Unit eth0:1-netdev.service entered failed state.
Nov 09 01:45:34 cg-gw systemd[1]: eth0:1-netdev.service failed.
warning: error(s) occured while switching to the new configuration
```
when i use this configuration, i have 2 ips on `eth0`, but i need a second interface to apply iptables rules to it.
```
networking.interfaces = { 
  eth0.ip4 = [ { address = "10.0.0.13"; prefixLength = 24; } { address = "10.0.0.5"; prefixLength = 24; } ];
};
```
```
# ip addr
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP group default qlen 1000
    link/ether be:54:2b:f2:81:ae brd ff:ff:ff:ff:ff:ff
    inet 10.0.0.13/24 scope global eth0
       valid_lft forever preferred_lft forever
    inet 10.0.0.5/24 scope global secondary eth0
       valid_lft forever preferred_lft forever
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10909
