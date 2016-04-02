From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container does not start after switching to 16.03
Date: Sat, 02 Apr 2016 15:07:19 +0000
Message-ID: <14381.c204731226@nixpkgs.nixlore.dev>
In-Reply-To: <14381@nixpkgs.nixlore.dev>
References: <14381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14381#issuecomment-204731226
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding more information:

First, I had the `safeff` container from the example above, then I changed it to be an nginx container.

My own configuration.nix has this now:
```
containers.nginx =
  { 
    autoStart = true;
    privateNetwork = true;
    hostAddress = "192.168.100.12";
    localAddress = "192.168.100.13";

    config =
      { config, pkgs, ... }:
      { environment.systemPackages = with pkgs; [
                nginx
            ];
      };
  };
```
I ran `nixos-rebuild switch`
```
zsh 780 # systemctl --all | grep container
  all-containers.service                                                                   loaded    inactive dead      All Containers
  container@nginx.service                                                                  loaded    active   running   Container 'nginx'
  container@safeff.service                                                                 loaded    active   running   Container 'safeff'
  system-container.slice                                                                   loaded    active   active    system-container.slice
```
It would seem the safeff container did not get cleaned up.
```
zsh 779 [130] # ifconfig
lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        inet6 ::1  prefixlen 128  scopeid 0x10<host>
        loop  txqueuelen 1  (Local Loopback)
        RX packets 266  bytes 30492 (29.7 KiB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 266  bytes 30492 (29.7 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

ve-nginx: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.100.12  netmask 255.255.255.255  broadcast 0.0.0.0
        inet6 fe80::f862:97ff:fe7a:2337  prefixlen 64  scopeid 0x20<link>
        ether fa:62:97:7a:23:37  txqueuelen 1000  (Ethernet)
        RX packets 8  bytes 648 (648.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 8  bytes 648 (648.0 B)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

ve-safeff: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 192.168.100.10  netmask 255.255.255.255  broadcast 0.0.0.0
        inet6 fe80::5099:5fff:fe5c:aede  prefixlen 64  scopeid 0x20<link>
        ether 52:99:5f:5c:ae:de  txqueuelen 1000  (Ethernet)
        RX packets 10  bytes 732 (732.0 B)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 18  bytes 1324 (1.2 KiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

wlp1s0: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet 10.30.26.127  netmask 255.255.254.0  broadcast 10.30.27.255
        inet6 fe80::4e34:88ff:fe6f:2520  prefixlen 64  scopeid 0x20<link>
        ether 4c:34:88:6f:25:20  txqueuelen 1000  (Ethernet)
        RX packets 91042  bytes 130970782 (124.9 MiB)
        RX errors 0  dropped 1  overruns 0  frame 0
        TX packets 25816  bytes 2947332 (2.8 MiB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0
```
Only after a reboot the old network interfaces and containers are gone.
