From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers-restart_networking test fails
Date: Sun, 23 Sep 2018 10:54:53 +0000
Message-ID: <47210.c423807935@nixpkgs.nixlore.dev>
In-Reply-To: <47210@nixpkgs.nixlore.dev>
References: <47210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47210#issuecomment-423807935
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During reconfiguration the `br0` bridge interface is destroyed and then recreated with the same name but a new interface id (while the container network namespace is unchanged):

Initial:
```
client# 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
client#     link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
client# 2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
client#     link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
client# 3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
client#     link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
client# 4: br0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
client#     link/ether b6:40:cc:8b:3b:25 brd ff:ff:ff:ff:ff:ff
client# 5: vb-webserver@if2: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue master br0 state UP mode DEFAULT group default qlen 1000
client#     link/ether b6:40:cc:8b:3b:25 brd ff:ff:ff:ff:ff:ff link-netnsid 0

```
After switching config:
```

client# 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
client#     link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
client# 2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
client#     link/ether 52:54:00:12:34:56 brd ff:ff:ff:ff:ff:ff
client# 3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast master br0 state UP mode DEFAULT group default
qlen 1000
client#     link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff
client# 5: vb-webserver@if2: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
client#     link/ether b6:40:cc:8b:3b:25 brd ff:ff:ff:ff:ff:ff link-netnsid 0
client# 6: br0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
client#     link/ether 52:54:00:12:01:01 brd ff:ff:ff:ff:ff:ff

```
