From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Thu, 05 Sep 2019 19:52:39 +0000
Message-ID: <49534.c528552622@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-528552622
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @flokli, networkd is not in use, but here is the output.  Bisect led to this particular commit and it reliably reproduces the arp problem.  I can provide more info if that would be helpful (cat /proc/net/bonding/bond0, ethtool, etc). IPs/MACs below masked for privacy.

```
[root@c2ipxe:~]# networkctl status bond0
WARNING: systemd-networkd is not running, output will be incomplete.

● 4: bond0
       Link File: /nix/store/gaz60mpylxry2qskvw045h803lv5lil6-systemd-242/lib/systemd/network/99-default.link
    Network File: n/a
            Type: bond
           State: n/a (unmanaged)
          Driver: bonding
      HW Address: xx:yy:zz:c0:ef:35
         Address: PrivIPv4
                  PubIPv4
                  PrivIPv6
                  PubIPv6
         Gateway: GatewayIPv4
                  GatewayIPv6

[root@c2ipxe:~]# networkctl status enp1s0f0
WARNING: systemd-networkd is not running, output will be incomplete.

● 2: enp1s0f0
       Link File: /nix/store/gaz60mpylxry2qskvw045h803lv5lil6-systemd-242/lib/systemd/network/99-default.link
    Network File: n/a
            Type: ether
           State: n/a (unmanaged)
            Path: pci-0000:01:00.0
          Driver: mlx5_core
          Vendor: Mellanox Technologies
           Model: MT27710 Family [ConnectX-4 Lx] (Stand-up ConnectX-4 Lx EN, 25GbE dual-port SFP28, PCIe3.0 x8, MCX4121A-ACAT)
      HW Address: xx:yy:zz:c0:ef:35

[root@c2ipxe:~]# networkctl status enp1s0f1
WARNING: systemd-networkd is not running, output will be incomplete.

● 3: enp1s0f1
       Link File: /nix/store/gaz60mpylxry2qskvw045h803lv5lil6-systemd-242/lib/systemd/network/99-default.link
    Network File: n/a
            Type: ether
           State: n/a (unmanaged)
            Path: pci-0000:01:00.1
          Driver: mlx5_core
          Vendor: Mellanox Technologies
           Model: MT27710 Family [ConnectX-4 Lx] (Stand-up ConnectX-4 Lx EN, 25GbE dual-port SFP28, PCIe3.0 x8, MCX4121A-ACAT)
      HW Address: xx:yy:zz:c0:ef:35
```
