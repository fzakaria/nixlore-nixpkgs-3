From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Fri, 14 Sep 2018 09:10:28 +0000
Message-ID: <46607.c421285743@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421285743
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I mentioned in one of my comment:
- `dynamicUser` can be used, but you don't have a "real" user, only created by systemd at service boot, and deleted at service stop. I _can_ be used here, but Sickbeard is checking user's password in `/etc/passwd`, which doesn't exist in that case and the application crashes (I tested it with Sickrage, so I assume that it's the same for other forks)
- `runtimeDirectory` can be used here, but as stated in the comment you linked, the directory is created under `/var/lib/<some directory>` and you don't have the choice for the location.
- creation of a specific user using Nixos `user` option creates a regular user.

So we can do three things here:
- creation of a `user` without fixed uid/gid and use of `runtimeDirectory`. We don't know the uid/gid chosen by Nixos and the datadir will be handled by systemd under `/var/lib/sickbeard` (for example).
  - Advantage: don't have to manage the datadir yourself, and let nixos decides the uid/gid. `ids.nix` will be less cluttered.
  - Disadvantage: you don't have a fixed uid/gid, but I don't see any impact here. The datadir is also fixed, preventing the user to chose his own datadir. That's fine by me, as I don't change its content manually, but it _could_ be an issue for some user that wants a specific folder or to use a specific `config.ini`
- creation of a `user` without fixed uid/gid and creation of the datadir by Nixos install phase:
  - Advantage: datadir can be customized
  - Disadvantage: more things to manage at Nixos level
- creation of a `user` with fixed uid/gid and creation of the datadir by Nixos install phase:
  - Advantage: fixed uid and datadir can be customized
  - Disadvantage: more things to manage at Nixos level and `ids.nix` will have more ids declared

So ultimately, there's no big differences.
 - if we want to customize `datadir`, then let's do it, but if there's no added value, we can let systemd handle this.
- we can declare a specific uid/gid for `sickbeard` user, but I don't see any added value here.
