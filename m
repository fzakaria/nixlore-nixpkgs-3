From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.network brdige problems
Date: Wed, 13 Feb 2019 09:36:40 +0000
Message-ID: <55687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55687
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I run a server which acts as host to load multiple kvm vms. While using 18.03 I did use systemd.network to setup the bridge and all worked fine. However if I switch to 18.09, pre-19.03 unstable or git master, I can't connect from the host to the internet anymore. The VMs still can access the network/internet.

The problem seems to be that for some reasons I do get two default gateways added. This was already the case in 18.03 but they default gw were the same, while they are different now in 18.09 (or newer).

### Steps to reproduce

In 18.03 I have the following in my configuration.nix
```

    # Setup Bridging via SystemD
    systemd.network = {
        enable = true;
        netdevs.br0.netdevConfig = {
            Name = "br0";
            Kind = "bridge";
        };
        networks = {
            br0.extraConfig = ''
                [Match]
                Name = br0

                [Network]
                DHCP = both
            '';
            eth0.extraConfig = ''
                [Match]
                Name=eth0

                [Network]
                Bridge=br0
            '';
        };
    };

    # Setup networking
    networking = {
        usePredictableInterfaceNames = true;
        hostName = "${mySecrets.hostname}"; # Define your hostname.
        hostId = "10101003";
        #  enable = true;  # Enables wireless. Disable when using network manager
        useDHCP = true;
        nameservers = [ "127.0.0.1" "10.10.10.1" "8.8.8.8" "8.8.4.4" ];
        firewall = {
            enable = false;
            allowPing = true;
            allowedUDPPorts = [ 5000 5001 ];
            allowedTCPPorts = [ 22 5000 5001 ];
            # Netcat: 5000
            # IPerf: 5001
        };
        enableIPv6 = false;
    };
```
This produces the following:
```
# systemctl version
systemd 237
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN -PCRE2 default-hierarchy=hybrid



# br0.netdev
[Match]

[NetDev]
Kind=bridge
Name=br0



# br0.network
[Match]

[Network]

[Match]
Name = br0

[Network]
DHCP = both



# eth0.network
[Match]

[Network]

[Match]
Name=eth0

[Network]
Bridge=br0



# brctl show
bridge name	bridge id		STP enabled	interfaces
br0		8000.6ee78ed569b8	no		eth0
							vnet0
							vnet1
							vnet2
							vnet3
virbr0		8000.5254000c1afd	yes		virbr0-nic



# ifconfig
br0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 10.10.10.3  netmask 255.255.255.0  broadcast 10.10.10.255
        inet6 2a02:169:802::cca  prefixlen 128  scopeid 0x0<global>
        inet6 fdfe:f8a3:6ff2:0:6ce7:8eff:fed5:69b8  prefixlen 64  scopeid 0x0<global>
        inet6 fdfe:f8a3:6ff2::cca  prefixlen 128  scopeid 0x0<global>
        inet6 fe80::6ce7:8eff:fed5:69b8  prefixlen 64  scopeid 0x20<link>
        inet6 2a02:169:802:0:6ce7:8eff:fed5:69b8  prefixlen 64  scopeid 0x0<global>
        ether 6e:e7:8e:d5:69:b8  txqueuelen 1000  (Ethernet)
        RX packets 8785009  bytes 10899963100 (10.1 GiB)
        RX errors 0  dropped 12  overruns 0  frame 0
        TX packets 18545906  bytes 23797648630 (22.1 GiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

eth0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 169.254.224.139  netmask 255.255.0.0  broadcast 169.254.255.255
        ether 10:7b:44:f2:bf:eb  txqueuelen 1000  (Ethernet)
        RX packets 10208298  bytes 11168228525 (10.4 GiB)
        RX errors 0  dropped 3492  overruns 0  frame 0
        TX packets 18631284  bytes 23897484046 (22.2 GiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
        device interrupt 16  memory 0xdf100000-df120000  

hb_cli: flags=4305<UP,POINTOPOINT,RUNNING,NOARP,MULTICAST>  mtu 1500
        inet 10.100.101.2  netmask 255.255.255.0  destination 10.100.101.2
        unspec 00-00-00-00-00-00-00-00-00-00-00-00-00-00-00-00  txqueuelen 100  (UNSPEC)
        RX packets 3865628  bytes 5392589938 (5.0 GiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 1779524  bytes 96009116 (91.5 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

jl_cli: flags=4305<UP,POINTOPOINT,RUNNING,NOARP,MULTICAST>  mtu 1500
        inet 10.10.11.3  netmask 255.255.255.0  destination 10.10.11.3
        unspec 00-00-00-00-00-00-00-00-00-00-00-00-00-00-00-00  txqueuelen 100  (UNSPEC)
        RX packets 2432  bytes 233671 (228.1 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 1375  bytes 144389 (141.0 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        loop  txqueuelen 1  (Local Loopback)
        RX packets 524  bytes 103864 (101.4 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 524  bytes 103864 (101.4 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

virbr0: flags=4099<UP,BROADCAST,MULTICAST>  mtu 1500
        inet 192.168.122.1  netmask 255.255.255.0  broadcast 192.168.122.255
        ether 52:54:00:0c:1a:fd  txqueuelen 1000  (Ethernet)
        RX packets 0  bytes 0 (0.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 0  bytes 0 (0.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

vnet0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        ether fe:54:00:ea:12:04  txqueuelen 1000  (Ethernet)
        RX packets 46657  bytes 17435373 (16.6 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 56716  bytes 8908691 (8.4 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

vnet1: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        ether fe:54:00:d9:33:f8  txqueuelen 1000  (Ethernet)
        RX packets 23714  bytes 5675913 (5.4 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 29393  bytes 5494692 (5.2 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

vnet2: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        ether fe:54:00:58:ee:46  txqueuelen 1000  (Ethernet)
        RX packets 70389  bytes 7669914 (7.3 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 80994  bytes 9348327 (8.9 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

vnet3: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        ether fe:54:00:b1:e5:c8  txqueuelen 1000  (Ethernet)
        RX packets 16577  bytes 1878409 (1.7 MiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 16778  bytes 1819563 (1.7 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

wg_home: flags=209<UP,POINTOPOINT,RUNNING,NOARP>  mtu 1420
        inet 10.200.0.2  netmask 255.255.255.255  destination 10.200.0.2
        unspec 00-00-00-00-00-00-00-00-00-00-00-00-00-00-00-00  txqueuelen 1  (UNSPEC)
        RX packets 4670101  bytes 2922397844 (2.7 GiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 16537847  bytes 22870685332 (21.2 GiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

wg_office: flags=209<UP,POINTOPOINT,RUNNING,NOARP>  mtu 1420
        inet 10.20.10.3  netmask 255.255.255.255  destination 10.20.10.3
        unspec 00-00-00-00-00-00-00-00-00-00-00-00-00-00-00-00  txqueuelen 1  (UNSPEC)
        RX packets 337  bytes 31004 (30.2 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 2864  bytes 189900 (185.4 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0



# ping google.com
PING google.com (172.217.168.46) 56(84) bytes of data.
64 bytes from 172.217.168.46: icmp_seq=1 ttl=49 time=2.32 ms

--- google.com ping statistics ---
1 packets transmitted, 1 received, 0% packet loss, time 0ms
rtt min/avg/max/mdev = 2.329/2.329/2.329/0.000 ms



# route
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
default         turris          0.0.0.0         UG    203    0        0 br0
default         turris          0.0.0.0         UG    1024   0        0 br0
10.10.10.0      0.0.0.0         255.255.255.0   U     203    0        0 br0
turris          0.0.0.0         255.255.255.255 UH    1024   0        0 br0
10.10.11.0      0.0.0.0         255.255.255.0   U     0      0        0 jl_cli
10.20.10.0      0.0.0.0         255.255.255.0   U     0      0        0 wg_office
10.100.101.0    0.0.0.0         255.255.255.0   U     0      0        0 hb_cli
10.200.0.0      0.0.0.0         255.255.255.0   U     0      0        0 wg_home
169.254.0.0     0.0.0.0         255.255.0.0     U     202    0        0 eth0
192.168.122.0   0.0.0.0         255.255.255.0   U     0      0        0 virbr0
```
the systemd files for the bridge look ok IMHO. However when checking the routing table, there's 2 default gateways define, albeit the same.

In Nixos 18.09 and pre-19.03 I use the following configuration file:
```

    # Setup Bridging via SystemD
    systemd.network = {
        enable = true;
        netdevs.br0.netdevConfig = {
            Name = "br0";
            Kind = "bridge";
        };
        networks = {
            eth0 = {
                matchConfig = { Name = "eth0"; };
                networkConfig = { Bridge = "br0"; };
            };
            br0 = {
                matchConfig = { Name = "br0"; };
                networkConfig = { DHCP = "yes"; };
            };
        };
    };

    # Setup networking
    networking = {
        usePredictableInterfaceNames = true;
        hostName = "${mySecrets.hostname}"; # Define your hostname.
        hostId = "10101003";
        #  enable = true;  # Enables wireless. Disable when using network manager
        useDHCP = true;
        nameservers = [ "127.0.0.1" "10.10.10.1" "8.8.8.8" "8.8.4.4" ];
        firewall = {
            enable = false;
            allowPing = true;
            allowedUDPPorts = [ 5000 5001 ];
            allowedTCPPorts = [ 22 5000 5001 ];
            # Netcat: 5000
            # IPerf: 5001
        };
        enableIPv6 = false;
    };
```
This produces the follwoing:
```
# systemctl version
systemd 239
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid



# br0.netdev
[Match]

[NetDev]
Kind=bridge
Name=br0



# br0.network
[Match]
Name=br0

[Network]
DHCP=yes



# eth0.network
[Match]
Name=eth0

[Network]
Bridge=br0



# brctl show
bridge name	bridge id		STP enabled	interfaces
br0		8000.6ee78ed569b8	no		eth0
							vnet0
							vnet1
							vnet2
							vnet3
virbr0		8000.5254000c1afd	yes		virbr0-nic



# ifconfig
br0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 10.10.10.3  netmask 255.255.255.0  broadcast 10.10.10.255
        ether 6e:e7:8e:d5:69:b8  txqueuelen 1000  (Ethernet)
        RX packets 310  bytes 45976 (44.8 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 153  bytes 22206 (21.6 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

eth0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 10.10.10.2  netmask 255.255.255.0  broadcast 10.10.10.255
        ether 10:7b:44:f2:bf:eb  txqueuelen 1000  (Ethernet)
        RX packets 360  bytes 56347 (55.0 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 254  bytes 30593 (29.8 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
        device interrupt 16  memory 0xdf100000-df120000  

hb_cli: flags=4305<UP,POINTOPOINT,RUNNING,NOARP,MULTICAST>  mtu 1500
        inet 10.100.101.2  netmask 255.255.255.0  destination 10.100.101.2
        unspec 00-00-00-00-00-00-00-00-00-00-00-00-00-00-00-00  txqueuelen 100  (UNSPEC)
        RX packets 1  bytes 48 (48.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 5  bytes 239 (239.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        loop  txqueuelen 1000  (Local Loopback)
        RX packets 127  bytes 10910 (10.6 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 127  bytes 10910 (10.6 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

virbr0: flags=4099<UP,BROADCAST,MULTICAST>  mtu 1500
        inet 192.168.122.1  netmask 255.255.255.0  broadcast 192.168.122.255
        ether 52:54:00:0c:1a:fd  txqueuelen 1000  (Ethernet)
        RX packets 0  bytes 0 (0.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 0  bytes 0 (0.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0



# ping google.com
PING google.com (172.217.168.46) 56(84) bytes of data.
From jus-law (10.10.10.2) icmp_seq=1 Destination Host Unreachable
From jus-law (10.10.10.2) icmp_seq=2 Destination Host Unreachable
From jus-law (10.10.10.2) icmp_seq=3 Destination Host Unreachable
From jus-law (10.10.10.2) icmp_seq=4 Destination Host Unreachable
From jus-law (10.10.10.2) icmp_seq=5 Destination Host Unreachable
From jus-law (10.10.10.2) icmp_seq=6 Destination Host Unreachable

--- google.com ping statistics ---
9 packets transmitted, 0 received, +6 errors, 100% packet loss, time 197ms
pipe 4



# ping 8.8.8.8
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
From 10.10.10.2 icmp_seq=1 Destination Host Unreachable
From 10.10.10.2 icmp_seq=2 Destination Host Unreachable
From 10.10.10.2 icmp_seq=3 Destination Host Unreachable
From 10.10.10.2 icmp_seq=4 Destination Host Unreachable
From 10.10.10.2 icmp_seq=5 Destination Host Unreachable

--- 8.8.8.8 ping statistics ---
7 packets transmitted, 0 received, +5 errors, 100% packet loss, time 150ms
pipe 4



# route
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
default         turris          0.0.0.0         UG    202    0        0 eth0
default         turris          0.0.0.0         UG    203    0        0 br0
10.10.10.0      0.0.0.0         255.255.255.0   U     202    0        0 eth0
10.10.10.0      0.0.0.0         255.255.255.0   U     203    0        0 br0
turris          0.0.0.0         255.255.255.255 UH    1024   0        0 br0
10.20.10.0      0.0.0.0         255.255.255.0   U     0      0        0 wg_office
10.100.101.0    0.0.0.0         255.255.255.0   U     0      0        0 hb_cli
10.200.0.0      0.0.0.0         255.255.255.0   U     0      0        0 wg_home
192.168.122.0   0.0.0.0         255.255.255.0   U     0      0        0 virbr0
```
The configs appear to be ok again. However this time I have two default gateways but with different iface uses.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Currently the server is booted into the 18.03 generation:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.81, NixOS, 18.03.git.327a847 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
 - channels(root): `"nixos-18.09.2137.168cbb39691"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55687
