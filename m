From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Turn on TCP_CONG_ADVANCED which allows TCP BBR to be a module.
Date: Wed, 17 Oct 2018 13:52:46 +0000
Message-ID: <48604.c430637140@nixpkgs.nixlore.dev>
In-Reply-To: <48604@nixpkgs.nixlore.dev>
References: <48604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48604#issuecomment-430637140
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which kernel were you testing? NixOS 18.09's Linux 4.14 seems to include BBR:

```
[root@hydra:~]# sysctl net.ipv4.tcp_congestion_control=bbr
net.ipv4.tcp_congestion_control = bbr

[root@hydra:~]# sysctl -a | grep cong
net.ipv4.tcp_allowed_congestion_control = bbr reno
net.ipv4.tcp_available_congestion_control = bbr reno
net.ipv4.tcp_congestion_control = bbr

[root@hydra:~]# ls -l /nix/store/jbkvclfhacpzn0xhpn1w5552zyj0892q-linux-4.14.76/lib/modules/4.14.76/kernel/net/ipv4/tcp_bbr.ko.xz
-r--r--r-- 1 root root 4272 Jan  1  1970 /nix/store/jbkvclfhacpzn0xhpn1w5552zyj0892q-linux-4.14.76/lib/modules/4.14.76/kernel/net/ipv4/tcp_bbr.ko.xz
```
