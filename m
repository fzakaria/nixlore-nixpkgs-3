From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: correct sysconfdir
Date: Fri, 21 Dec 2018 03:43:29 +0000
Message-ID: <52592.c449232584@nixpkgs.nixlore.dev>
In-Reply-To: <52592@nixpkgs.nixlore.dev>
References: <52592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52592#issuecomment-449232584
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if the NixOS module does not support configuration, users should still be able to use `environment.etc.[…]` option. Since patching it like fwupd is quite simple, I suggest we do that instead.

Yes we can do that, but we'd also need to add
```
environment.etc."geoclue/geoclue.conf".source = "${pkgs.geoclue2}/etc/geoclue/geoclue.conf";
```
to the NixOS module.

Prior to the update to geoclue it was just reading the bundled config within its own prefix.

I actually wasn't going for an improvement like that, just restore how it was.
