From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Fri, 01 Feb 2019 14:26:34 +0000
Message-ID: <50254.c459739390@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-459739390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this might have something to do with the issue:

```ShellSession
$ journalctl -u gvfs-daemon --user -b
-- Logs begin at Sat 2019-01-19 01:26:34 UTC, end at Fri 2019-02-01 14:24:08 UTC. --
Feb 01 13:48:03 nixos systemd[968]: Starting Virtual filesystem service...
Feb 01 13:48:03 nixos systemd[968]: Started Virtual filesystem service.
Feb 01 13:48:03 nixos .gvfsd-fuse-wra[1016]: g_object_new_with_properties: assertion 'G_TYPE_IS_OBJECT (object_type)' failed
Feb 01 13:48:03 nixos .gvfsd-fuse-wra[1016]: g_volume_monitor_get_mounts: assertion 'G_IS_VOLUME_MONITOR (volume_monitor)' failed
Feb 01 13:48:03 nixos .gvfsd-fuse-wra[1016]: invalid (NULL) pointer instance
Feb 01 13:48:03 nixos .gvfsd-fuse-wra[1016]: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Feb 01 13:48:03 nixos .gvfsd-fuse-wra[1016]: invalid (NULL) pointer instance
Feb 01 13:48:03 nixos .gvfsd-fuse-wra[1016]: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Feb 01 14:21:29 nixos .gvfsd-fuse-wra[1016]: invalid (NULL) pointer instance
Feb 01 14:21:29 nixos .gvfsd-fuse-wra[1016]: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Feb 01 14:21:29 nixos .gvfsd-fuse-wra[1016]: invalid (NULL) pointer instance
Feb 01 14:21:29 nixos .gvfsd-fuse-wra[1016]: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Feb 01 14:21:29 nixos .gvfsd-fuse-wra[1016]: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Feb 01 14:23:03 nixos systemd[968]: Stopping Virtual filesystem service...
Feb 01 14:23:03 nixos systemd[968]: Stopped Virtual filesystem service.
Feb 01 14:23:11 nixos systemd[968]: Starting Virtual filesystem service...
Feb 01 14:23:11 nixos systemd[968]: Started Virtual filesystem service.
```
