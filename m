From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: ZFS Event Daemon misses events
Date: Fri, 08 May 2020 09:39:24 +0000
Message-ID: <87251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87251
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The ZFS Event Daemon misses all ZFS events.

**To Reproduce**
N/A

**Expected behavior**
The ZFS Event Daemon should process all ZFS events.

**Additional context**
In my NixOps-managed server, when I use the `nixos-20.03-small` channel, I noticed all ZFS events are missed by ZED:
```
[root@myhostname:~]# zpool events 
TIME                           CLASS
May  8 2020 09:28:47.408749575 sysevent.fs.zfs.history_event
May  8 2020 09:28:47.421749574 ereport.fs.zfs.config_cache_write
May  8 2020 09:28:47.421749574 sysevent.fs.zfs.config_sync
May  8 2020 09:28:47.421749574 sysevent.fs.zfs.pool_import
May  8 2020 09:28:47.426749574 sysevent.fs.zfs.history_event
May  8 2020 09:28:47.439749573 sysevent.fs.zfs.config_sync
May  8 2020 09:28:48.738749500 sysevent.fs.zfs.config_sync

[root@myhostname:~]# journalctl SYSLOG_IDENTIFIER=zed -b
-- Logs begin at Wed 2020-05-06 13:01:20 UTC, end at Fri 2020-05-08 09:29:05 UTC. --
May 08 09:28:52 myhostname zed[1145]: ZFS Event Daemon 0.8.3-1 (PID 1145)
May 08 09:28:52 myhostname zed[1145]: Processing events since eid=0
```

If I switch to the `nixos-unstable` channel, I noticed all ZFS events are seen by ZED:
```
[root@myhostname:~]# zpool events 
TIME                           CLASS
May  8 2020 09:26:10.655905336 sysevent.fs.zfs.history_event
May  8 2020 09:26:10.681905337 ereport.fs.zfs.config_cache_write
May  8 2020 09:26:10.681905337 sysevent.fs.zfs.config_sync
May  8 2020 09:26:10.681905337 sysevent.fs.zfs.pool_import
May  8 2020 09:26:10.685905337 sysevent.fs.zfs.history_event
May  8 2020 09:26:10.694905337 sysevent.fs.zfs.config_sync
May  8 2020 09:26:12.747905380 sysevent.fs.zfs.config_sync

[root@myhostname:~]# journalctl SYSLOG_IDENTIFIER=zed -b
-- Logs begin at Wed 2020-05-06 13:01:20 UTC, end at Fri 2020-05-08 09:26:36 UTC. --
May 08 09:26:16 myhostname zed[1156]: ZFS Event Daemon 0.8.3-1 (PID 1156)
May 08 09:26:16 myhostname zed[1156]: Processing events since eid=0
May 08 09:26:17 myhostname zed[1253]: eid=1 class=history_event pool_guid=0x7B72EEB52C6752BF
May 08 09:26:17 myhostname zed[1285]: eid=2 class=config_cache_write pool_guid=0x7B72EEB52C6752BF
May 08 09:26:18 myhostname zed[1384]: eid=3 class=config_sync pool_guid=0x7B72EEB52C6752BF
May 08 09:26:19 myhostname zed[1393]: eid=4 class=pool_import pool_guid=0x7B72EEB52C6752BF
May 08 09:26:21 myhostname zed[1422]: eid=5 class=history_event pool_guid=0x7B72EEB52C6752BF
May 08 09:26:21 myhostname zed[1424]: eid=6 class=config_sync pool_guid=0x7B72EEB52C6752BF
May 08 09:26:22 myhostname zed[1430]: eid=7 class=config_sync pool_guid=0x7B72EEB52C6752BF
```

**Notify maintainers**
@Mic92 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  - zfs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87251
