From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Fri, 07 Feb 2020 13:22:40 +0000
Message-ID: <79258.c583386752@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-583386752
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem is that anbox can't connect to network.
```
$ adb shell
x86_64:/ $ ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
11: eth0@if12: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether d6:e6:63:9c:d2:d7 brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet 192.168.250.2/24 brd 192.168.250.255 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::d4e6:63ff:fe9c:d2d7/64 scope link 
       valid_lft forever preferred_lft forever
x86_64:/ $ ping 8.8.8.8
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
From 192.168.250.2: icmp_seq=1 Destination Host Unreachable
From 192.168.250.2: icmp_seq=2 Destination Host Unreachable
From 192.168.250.2: icmp_seq=3 Destination Host Unreachable
^C
--- 8.8.8.8 ping statistics ---
6 packets transmitted, 0 received, +3 errors, 100% packet loss, time 5131ms
pipe 4
1|x86_64:/ $ ip route
192.168.250.0/24 dev eth0  proto kernel  scope link  src 192.168.250.2 
```
It seems that we need to add manually default gateway, but i can't ``su``
https://github.com/anbox/anbox/issues/443#issuecomment-345449671
```
x86_64:/ $ su 
/system/bin/sh: su: can't execute: Permission denied
```
