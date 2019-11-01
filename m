From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disabling ipv6 globally does not apply to all adapters
Date: Fri, 01 Nov 2019 16:52:34 +0000
Message-ID: <72451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72451
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS version: 19.09

I disabled ipv6 via `networking.enableIPv6 = false;` like described in the manual, but it doesn't apply for my wifi adapter as you can see:

```
$ sudo sysctl -a | grep disable_ipv6
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.br-7e76217ab500.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
net.ipv6.conf.docker0.disable_ipv6 = 1
net.ipv6.conf.lo.disable_ipv6 = 1
net.ipv6.conf.tun0.disable_ipv6 = 1
net.ipv6.conf.tun1.disable_ipv6 = 1
net.ipv6.conf.vboxnet0.disable_ipv6 = 1
net.ipv6.conf.virbr0.disable_ipv6 = 1
net.ipv6.conf.virbr0-nic.disable_ipv6 = 1
net.ipv6.conf.wlp2s0.disable_ipv6 = 0

```

The interface has ipv6 addresses and when I try to ping google it uses ipv6.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72451
