From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add BitTorrent Sync service module
Date: Mon, 03 Mar 2014 21:15:28 +0000
Message-ID: <1873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1873
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a BitTorrent Sync service module with all the supported configuration options from the JSON configuration file. You can use it through a UI or through the config file to sync specific directories (the two are mutually exclusive).

This module also has one interesting aspect I haven't seen exploited in a NixOS module before: multi-instance `systemd` units. Note in particular the `btsync@` unit.

This allows the administrator to selectively start instances of the `btsync` service on-demand for a user with their own configuration file. For example, I can have my own config file at `/home/a/.config/btsync.conf`, and the administrator can start my instance with

``` bash
$ systemctl start btsync@a
```

which will start an independent service under my user with my configuration file. For the record, I took this idea from ArchLinux.

I suppose in an ideal world, instead of multi-instance services we would use systemd user services (ref #1689) but as that's not done yet, I find this works adequately. I'm open to other recommendations, however.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1873
base-commit: 042f85cdd0586da8b7649f48389e6ac607c8b416
