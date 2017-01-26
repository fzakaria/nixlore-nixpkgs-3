From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 09:37:39 +0000
Message-ID: <16654.c275345282@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275345282
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh I pulled in your changes and made quite a few. I totally forgot where I'd left off too but I believe I have a unified `setuid-wrapper` and `setcap-wrapper` module now.

I've tested this on an EC2 machine (thank you for that idea):

```
[parnell@ip-172-30-0-194:/root/nixpkgs-awake]$ ping google.com
cap_setpcap in set, skipping it
raised cap_net_raw+p into the Ambient capability set
PING google.com (172.217.7.142) 56(84) bytes of data.
64 bytes from iad30s08-in-f142.1e100.net (172.217.7.142): icmp_seq=1 ttl=49 time=1.21 ms
64 bytes from iad30s08-in-f142.1e100.net (172.217.7.142): icmp_seq=2 ttl=49 time=1.24 ms
```
