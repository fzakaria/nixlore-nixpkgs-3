From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Every LXD container fails to start
Date: Mon, 14 Oct 2019 17:27:39 +0000
Message-ID: <69818.c541810400@nixpkgs.nixlore.dev>
In-Reply-To: <69818@nixpkgs.nixlore.dev>
References: <69818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69818#issuecomment-541810400
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with #70209 merged on top inside a nogui VM

```
[root@nixos:~]# lxd init
Would you like to use LXD clustering? (yes/no) [default=no]:  
Do you want to configure a new storage pool? (yes/no) [default=yes]: 
Name of the new storage pool [default=default]: 
Name of the storage backend to use (btrfs, dir, lvm) [default=btrfs]: dir
Would you like to connect to a MAAS server? (yes/no) [default=no]: 
Would you like to create a new local network bridge? (yes/no) [default=yes]: 
What should the new bridge be called? [default=lxdbr0]: 
What IPv4 address should be used? (CIDR subnet notation, “auto” or “none”) [default=auto]: 
What IPv6 address should be used? (CIDR subnet notation, “auto” or “none”) [default=auto]: 
Would you like LXD to be available over the network? (yes/no) [default=no]: 
Would you like stale cached images to be updated automatically? (yes/no) [default=yes] 
Would you like a YAML "lxd init" preseed to be printed? (yes/no) [default=no]: 

[root@nixos:~]# lxc launch images:alpine/3.10
Creating the container
Container name is: superb-kingfish          
Starting superb-kingfish

[root@nixos:~]# lxc list
+-----------------+---------+----------------------+-----------------------------------------------+------------+-----------+
|      NAME       |  STATE  |         IPV4         |                     IPV6                      |    TYPE    | SNAPSHOTS |
+-----------------+---------+----------------------+-----------------------------------------------+------------+-----------+
| superb-kingfish | RUNNING | 10.202.182.82 (eth0) | fd42:c87d:5a30:1d5c:216:3eff:fe5f:6ecd (eth0) | PERSISTENT | 0         |
+-----------------+---------+----------------------+-----------------------------------------------+------------+-----------+

[root@nixos:~]# lxc exec superb-kingfish -- ls -la /bin
total 892
drwxr-xr-x    2 root     root          4096 Oct 14 13:00 .
drwxr-xr-x   19 root     root          4096 Oct 14 13:00 ..
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 arch -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 ash -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 base64 -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 bbconfig -> /bin/busybox
---s--x--x    1 root     root         14040 Jun 12 17:52 bbsuid
-rwxr-xr-x    1 root     root        833104 Jun 12 17:52 busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 cat -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 chgrp -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 chmod -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 chown -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 conspy -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 cp -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 date -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 dd -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 df -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 dmesg -> /bin/busybox
lrwxrwxrwx    1 root     root            12 Jun 19 17:14 dnsdomainname -> /bin/busybox
...
```
