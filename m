From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Wed, 27 Nov 2019 19:11:30 +0000
Message-ID: <74283.c559216835@nixpkgs.nixlore.dev>
In-Reply-To: <74283@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#issuecomment-559216835
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir here is effectively the process I executed to validate the module

First starting with a minimal config, no ib enabled
```
{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # Users on this system
      ./system-users.nix
      # Defaults
      ./modules/base.nix
    ];

  networking = {
    hostName = "stcg-us-0005-11";
    hostId = "b08b87f6";
    interfaces.enp24s0f0.useDHCP = true;
  };

  environment.systemPackages = with pkgs; [ vim ];
  
}
```
because of the intree kernel drivers we see an infiniband device and surprisingly a uverbs device, but no network interface or anything else
```
[ogle@stcg-us-0005-11:~]$ ls /sys/class/net
enp1s0f0  enp1s0f1  enp24s0f0  enp24s0f1  lo

[ogle@stcg-us-0005-11:~]$ ls /sys/class/infiniband
mlx5_0

[ogle@stcg-us-0005-11:~]$ ls /dev/infiniband
uverbs0
```
enable the service in the config
```
{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # Users on this system
      ./system-users.nix
      # Defaults
      ./modules/base.nix
      # Infiniband
      ./modules/infiniband/infiniband.nix
    ];

  networking = {
    hostName = "stcg-us-0005-11";
    hostId = "b08b87f6";
    interfaces.enp24s0f0.useDHCP = true;
    
    ib-interfaces.enable = true;
  };

  environment.systemPackages = with pkgs; [ vim ];
  
}
```
All of these services/udev rules fire on boot, so....
*REBOOT*
ok now take a look at what we have. 
```
[ogle@stcg-us-0005-11:~]$ ls /sys/class/net
enp1s0f0  enp1s0f1  enp24s0f0  enp24s0f1  ibp59s0  lo

[ogle@stcg-us-0005-11:~]$ ls /sys/class/infiniband
mlx5_0

[ogle@stcg-us-0005-11:~]$ ls /dev/infiniband
issm0  rdma_cm  umad0  uverbs0
```
we have a new network interface `ibp59s0` (this is the ipoib device) and a number of new infiniband devices listed. Lets go ahead and configure the new network interface
```
{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # Users on this system
      ./system-users.nix
      # Defaults
      ./modules/base.nix
      # Infiniband
      ./modules/infiniband/infiniband.nix
    ];

  networking = {
    hostName = "stcg-us-0005-11";
    hostId = "b08b87f6";
    interfaces.enp24s0f0.useDHCP = true;
    
    ib-interfaces.enable = true;
    interfaces.ibp59s0 = {
      ipv4.addresses = [ {
        address = "172.16.1.111";
        prefixLength = 24;
      }];
    };
  };

  environment.systemPackages = with pkgs; [ vim ];
  
}
```
Finally a sanity check of functionality 
test ip over ib
```
[ogle@stcg-us-0005-11:~]$ ping 172.16.1.1
PING 172.16.1.1 (172.16.1.1) 56(84) bytes of data.
64 bytes from 172.16.1.1: icmp_seq=1 ttl=64 time=0.465 ms
64 bytes from 172.16.1.1: icmp_seq=2 ttl=64 time=0.124 ms
64 bytes from 172.16.1.1: icmp_seq=3 ttl=64 time=0.152 ms
64 bytes from 172.16.1.1: icmp_seq=4 ttl=64 time=0.120 ms
^C
--- 172.16.1.1 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3084ms
rtt min/avg/max/mdev = 0.120/0.215/0.465/0.144 ms
```
test rdma (see https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/7/html/networking_guide/sec-testing_early_infiniband_rdma_operation)

on another machine start a server
```
ogle@stcg-us-0005-05:~$ ibping -S -C mlx5_0 -P 1
```
on the nixos machine
Note if you dont want your users to require sudo, you need to modify the udev rules
```
ogle@stcg-us-0005-05:~$ ibping -S -C mlx5_0 -P 1
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.021 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.021 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.023 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.022 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.022 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.023 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.024 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.021 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.025 ms
Pong from stcg-us-0005-05.(none) (Lid 21): time 0.025 ms

--- stcg-us-0005-05.(none) (Lid 21) ibping statistics ---
10 packets transmitted, 10 received, 0% packet loss, time 10000 ms
rtt min/avg/max = 0.021/0.022/0.026 ms
```
