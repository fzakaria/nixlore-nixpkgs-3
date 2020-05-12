From: "netvl" <netvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Tue, 12 May 2020 07:53:10 +0000
Message-ID: <80933.c627176769@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-627176769
X-GitHub-Login: netvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this issue as well. Note that the `qbittorrent-nox` package provides the `qbittorrent-nox@.service` template unit. There seem to be no simple way to enable it for my user, something like `qbittorrent-nox@netvl.service`, because if I add it like this:
```
systemd.services."qbittorrent-nox@netvl" = {
  wantedBy = [ "multi-user.target" ];
};

# or maybe

systemd.units."qbittorrent-nox@netvl.service" = {
  wantedBy = [ "multi-user.target" ];
};
```

then `nixos-rebuild` generates either a dummy service or an empty unit file at `/etc/systemd/system/qbittorrent-nox@netvl.service` (putting it next to the correct `qbittorrent-nox@.service`), and links to it instead of linking to the generic template unit provided by the package.

I don't see any easy way to enable pre-existing template unit, except for creating another unit without any logic but with a dependency to the template unit, which seems really hacky and totally unnecessary given that systemd supports the use case natively.
