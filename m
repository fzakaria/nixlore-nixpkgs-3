From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty networking.nameservers wipes /etc/resolv.conf after a rebuild
Date: Wed, 22 May 2019 15:41:59 +0000
Message-ID: <61490.c494858439@nixpkgs.nixlore.dev>
In-Reply-To: <61490@nixpkgs.nixlore.dev>
References: <61490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61490#issuecomment-494858439
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned [here](https://github.com/NixOS/nixpkgs/issues/61645#issuecomment-493600546), it seems like #60904 might be related?
In particular:
```
# Default is symlink, we previously used resolvconf, dunno.
    "-Dconfig_dns_rc_manager_default=resolvconf"
```
