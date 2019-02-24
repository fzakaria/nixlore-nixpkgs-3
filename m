From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Sun, 24 Feb 2019 17:34:54 +0000
Message-ID: <56306.c466797736@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-466797736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, on a machine where the *short* addresses are preferred I still get **the same** sysctl as on the one preferring the long addresses:
```
# sysctl net/ipv6/conf | grep use_tempaddr
net.ipv6.conf.all.use_tempaddr = 0
net.ipv6.conf.default.use_tempaddr = 0
net.ipv6.conf.eno1.use_tempaddr = 0
net.ipv6.conf.lo.use_tempaddr = -1
```
