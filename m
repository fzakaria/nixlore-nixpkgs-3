From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers should specify exactly what goes into resolve.conf
Date: Sat, 23 Jan 2016 10:59:53 +0000
Message-ID: <12550.c174171542@nixpkgs.nixlore.dev>
In-Reply-To: <12550@nixpkgs.nixlore.dev>
References: <12550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12550#issuecomment-174171542
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found the same effect can be achieved by using `dnsmasq` :D

```
services.dnsmasq.enable = true;
services.dnsmasq.servers = [ "$my-name-server" ]
```
