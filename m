From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Fri, 24 Jul 2020 11:24:51 +0000
Message-ID: <60900.c663493132@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-663493132
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But does your multi-user.target depend on it?

Yes `multi-user.target` depends on `network-online.target`. I am not quite sure why that is the case though.

```
$ systemd-analyze critical-chain
The time when unit became active or started is printed after the "@" character.
The time the unit took to start is printed after the "+" character.

multi-user.target @11.485s
└─network-online.target @11.485s
  └─dhcpcd.service @3.216s +8.268s
      └─basic.target @3.211s
...
```
