From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Fri, 13 Sep 2019 11:13:59 +0000
Message-ID: <18962.c531197840@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-531197840
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came  up with an another workaround for you @tadfisher .  networkd loads `.network` files lexographically. So if a user wants to override the _match all_ behaviour in `99-main.network`,  create a `98-tun.network` with a more specific match, and make it explicitly unmanaged.
```
systemd.networks."98-tun" = {
  matchConfig.Match = "tun*";
  networkConfig.Managed = "no";
};
```
