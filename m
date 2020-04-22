From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Digitalocean metadata doesn't work anymore after switching to 20.03
Date: Wed, 22 Apr 2020 17:23:19 +0000
Message-ID: <85796.c617917792@nixpkgs.nixlore.dev>
In-Reply-To: <85796@nixpkgs.nixlore.dev>
References: <85796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85796#issuecomment-617917792
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue with `networkd` + `systemd-nspawn`. It seems to think `169.254.*.*` is free and allocates the network range to a container I started up.

```
[root@localhost:~]# route -n
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
0.0.0.0         174.138.0.1     0.0.0.0         UG    1024   0        0 ens3
0.0.0.0         0.0.0.0         0.0.0.0         U     2048   0        0 vz-nixos
169.254.0.0     0.0.0.0         255.255.0.0     U     0      0        0 vz-nixos
174.138.0.0     0.0.0.0         255.255.240.0   U     0      0        0 ens3
174.138.0.1     0.0.0.0         255.255.255.255 UH    1024   0        0 ens3
192.168.29.0    0.0.0.0         255.255.255.0   U     0      0        0 vz-nixo

```
