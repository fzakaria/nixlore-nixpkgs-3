From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Turn on TCP_CONG_ADVANCED which allows TCP BBR to be a module.
Date: Wed, 10 Apr 2019 13:55:59 +0000
Message-ID: <48604.c481701359@nixpkgs.nixlore.dev>
In-Reply-To: <48604@nixpkgs.nixlore.dev>
References: <48604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48604#issuecomment-481701359
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using nixpkgs master with the hardened 4.19 kernel and

```
  boot.kernel.sysctl = {
    "net.core.default_qdisc"             = "fq";
    "net.ipv4.tcp_congestion_control"    = "bbr";
  };
```

works fine for me.

```
net.ipv4.tcp_allowed_congestion_control = reno bbr
net.ipv4.tcp_available_congestion_control = reno bbr
net.ipv4.tcp_congestion_control = bbr
```
