From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Sun, 24 Jun 2018 19:14:36 +0000
Message-ID: <41871.c399780255@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-399780255
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After all the source is only downloaded once and then cached until the hash changes...

@xeji this is true for anyone using the hydra binary cache, but it's not true for users who aren't -- either because they have a non-root installation in a non-standard store path, or they prefer to build from source to avoid trusting third-party binaries.  For these users, fragile source urls are somewhat of an annoyance, because they more frequently rely on them.  

It looks like the content-addressed tarballs.nixos.org mirror doesn't automatically mirror source tarballs as they're added, since they're often missing. I see some maintainers perl scripts for mirroring, so I assume it's a manual process?  

At any rate, when upstream gives us N equivalent mirror sites, it's somewhat nice to allow swapping between them, as we do in [mirrors.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix).  If nothing else, preferring an HTTPS one over FTP when possible is nice :)
