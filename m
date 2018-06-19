From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Tue, 19 Jun 2018 19:59:39 +0000
Message-ID: <42269.c398525856@nixpkgs.nixlore.dev>
In-Reply-To: <42269@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#issuecomment-398525856
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probable output when no devices are broken:
```
-- Logs begin at Sat 2018-06-16 01:41:18 IST, end at Tue 2018-06-19 20:59:04 IST. --
Jun 19 20:53:44 tsugumi systemd[1]: Starting Import ZFS pool "stash"...
Jun 19 20:53:44 tsugumi zfs-import-stash-start[3705]: importing ZFS pool "stash"...no pools available to import
Jun 19 20:53:44 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:45 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:45 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:46 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:46 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:47 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:47 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:48 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:48 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:49 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:49 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:50 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:50 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:51 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:51 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:52 tsugumi zfs-import-stash-start[3705]: no pools available to import
Jun 19 20:53:52 tsugumi zfs-import-stash-start[3705]: Pool stash in state MISSING, waiting
Jun 19 20:53:55 tsugumi zfs-import-stash-start[3705]: Pool stash in state DEGRADED, waiting
Jun 19 20:53:58 tsugumi zfs-import-stash-start[3705]: Successfully imported stash
Jun 19 20:53:58 tsugumi systemd[1]: Started Import ZFS pool "stash".
```
