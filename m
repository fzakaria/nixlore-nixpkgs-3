From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_fortisslvpn: init at 1.2.4
Date: Sun, 18 Jun 2017 09:12:43 +0000
Message-ID: <25925.c309265795@nixpkgs.nixlore.dev>
In-Reply-To: <25925@nixpkgs.nixlore.dev>
References: <25925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25925#issuecomment-309265795
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@selaux this doesn't quite seem to work:
```
Jun 18 10:55:04 monoid NetworkManager[977]: <warn>  [1497776104.7903] vpn-connection[0x1cce480,5a9bd04c-2eef-46c2-ab1d-21232ebfb52d,"HC",0]: VPN connection: failed to connect: 'Failed to create file “/tmp/lib/NetworkManager-fortisslvpn/5a9bd04c-2eef-46c2-ab1d-21232ebfb52d.config.Q3C61Y”: No such file or directory'
```
It appears to require that a `/tmp/lib` directory exists. I guess this is something you would have to patch in the sources.

PS: Is it supposed to support 2FA ?
