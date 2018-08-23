From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not work nftable on linux kernel 4.17
Date: Thu, 23 Aug 2018 17:16:03 +0000
Message-ID: <45483.c415498184@nixpkgs.nixlore.dev>
In-Reply-To: <45483@nixpkgs.nixlore.dev>
References: <45483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45483#issuecomment-415498184
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it means, that it still works with older kernels?

When I saw the error my first idea was,
 that it cannot resolve the protocol string `icmp` to its protocol number `1`:
Usually this is done by reading `/etc/protocols`.

```
$ grep icmp /etc/protocols
icmp             1 ICMP           # Internet Control Message
ipv6-icmp        58 IPv6-ICMP     # ICMP for IPv6
```
