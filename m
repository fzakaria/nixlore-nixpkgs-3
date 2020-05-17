From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace nscd caching with systemd-resolved
Date: Sun, 17 May 2020 22:16:02 +0000
Message-ID: <51911.c629869053@nixpkgs.nixlore.dev>
In-Reply-To: <51911@nixpkgs.nixlore.dev>
References: <51911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51911#issuecomment-629869053
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These days, `nscd` doesn't cache most things anymore, it just acts as a proxy to expose nss modules system-wide.
The only thing that's still cached by it is `hosts` (and only in the `positive` case).
We do much less manual invalidation (only in `update-users-groups.pl` and in `nixos/modules/config/resolvconf.nix`).

The PRs mentioned in https://github.com/NixOS/nixpkgs/issues/86350 made the configuration and order of NSS modules much cleaner.

In case people enable `systemd-resolved`, we set `resolve [!UNAVAIL=return]` - otherwise, it's just `hosts: files mymachines dns myhostname`.

IMHO, by now, we could just disable the positive `hosts` caching too:
 - systems with `systemd-resolved` will get caching via it
 - systems without it, but another local resolver configured (likely via the `dns` module and a matching `/etc/resolv.conf`) will use its local cache
 - users without resolved and without their own custom local resolver and without any custom config will use whatever dns server the DHCP server told them to use - which is the same behaviour as on non-networkd distros.

@arianvp could you file a PR disabling the remaining caching in nscd? Then, we could also remove the invalidation in `nixos/modules/config/resolvconf.nix`. I'd keep the one in `update-users-groups.pl`, as another safety net against users who did enable user/group caching.
