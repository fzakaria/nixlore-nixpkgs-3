From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Plex Media Server
Date: Tue, 09 Jun 2015 03:03:25 +0000
Message-ID: <7418.c110207580@nixpkgs.nixlore.dev>
In-Reply-To: <7418@nixpkgs.nixlore.dev>
References: <7418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7418#issuecomment-110207580
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After enabling plex

```
nixpkgs.config.allowUnfree = true;
services.plex.enable = true;
```

and doing `nixos-rebuild switch` I got

```
Jun 09 02:30:40 nixos systemd[1]: Starting Plex Media Server...
Jun 09 02:30:40 nixos plex-pre-start[28055]: Creating initial Plex data directory in "/var/lib/plex".
Jun 09 02:30:40 nixos plex-pre-start[28055]: Preparing plugin directory.
Jun 09 02:30:40 nixos plex-pre-start[28055]: Removing old symlinks.
Jun 09 02:30:40 nixos plex-pre-start[28055]: Symlinking plugins.
Jun 09 02:30:40 nixos systemd[1]: Started Plex Media Server.
Jun 09 02:30:40 nixos sh[28069]: terminate called after throwing an instance of 'boost::filesystem::filesystem_error'
Jun 09 02:30:40 nixos sh[28069]: what():  boost::filesystem::create_directory: Permission denied: "/var/lib/plex/Plex Media Server/Logs"
Jun 09 02:30:40 nixos sh[28069]: ****** PLEX MEDIA SERVER CRASHED, CRASH REPORT WRITTEN: /var/lib/plex/Plex Media Server/Crash Reports/1ab8e852-c01f-24bb-3c94f5d1-63497a84-v-0.9.11.16.958-80f1748.dmp
Jun 09 02:30:40 nixos systemd[1]: plex.service: main process exited, code=killed, status=6/ABRT
Jun 09 02:30:40 nixos systemd[1]: Unit plex.service entered failed state.
Jun 09 02:30:40 nixos systemd[1]: plex.service failed.
```

After

```
chown plex:plex /var/lib/plex/.skeleton
chown plex:plex /var/lib/plex/Plex\ Media\ Server
systemctl restart plex
```

everything works great!
