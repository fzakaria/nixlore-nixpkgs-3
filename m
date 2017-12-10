From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container terminate doesn't terminate systemd in container, container hangs
Date: Sun, 10 Dec 2017 22:47:23 +0000
Message-ID: <32551.c350588081@nixpkgs.nixlore.dev>
In-Reply-To: <32551@nixpkgs.nixlore.dev>
References: <32551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32551#issuecomment-350588081
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


After 90 seconds, systemd kills the container with a SIGKILL, so that way the hang is eventually resolved.

This is what the log of `systemctl status container@container--0.service` looks like:

```
Dec 10 22:39:10 corp1 systemd[1]: Stopping Container 'container--0'...
Dec 10 22:39:10 corp1 container container--0[16886]: container-node-3 login: [  OK  ] Stopped target Timers.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Daily Cleanup of Temporary Directories.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target Multi-User System.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Journalbeat log shipper...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Removed slice system-getty.slice.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping glusterVolumeRunningCheckWatchdog.service...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target Host and Network Name Lookups.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping stolon-keeper.service...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Nginx Web Server...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping etcd key-value store...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping D-Bus System Message Bus...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target Swap.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Gluster Events Notifier...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping consul.service...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Login Service...
Dec 10 22:39:10 corp1 container container--0[16886]:          Unmounting /nix/var/nix/daemon-socket...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target Login Prompts.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Console Getty...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping GlusterFS, a clustered file-system server...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping filebeat log shipper...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping SSH Daemon...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Dnsmasq Daemon...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping stolon-sentinel.service...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped D-Bus System Message Bus.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped SSH Daemon.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Console Getty.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Gluster Events Notifier.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped stolon-sentinel.service.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Login Service.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped glusterVolumeRunningCheckWatchdog.service.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Permit User Sessions...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped GlusterFS, a clustered file-system server.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Permit User Sessions.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target User and Group Name Lookups.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping Name Service Cache Daemon...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target Remote File Systems.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Name Service Cache Daemon.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Dnsmasq Daemon.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Nginx Web Server.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Unmounted /nix/var/nix/daemon-socket.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping stolon-proxy.service...
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping nginxAfterGlusterfs.service...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Create Volatile Files and Directories.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped stolon-proxy.service.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped nginxAfterGlusterfs.service.
Dec 10 22:39:10 corp1 container container--0[16886]:          Unmounting /var/custom/files...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Unmounted /var/custom/files.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped target Network is Online.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped filebeat log shipper.
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped Journalbeat log shipper.
Dec 10 22:39:10 corp1 container container--0[16886]:          Stopping beatsAfterTinc.service...
Dec 10 22:39:10 corp1 container container--0[16886]: [  OK  ] Stopped beatsAfterTinc.service.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: State 'stop-sigterm' timed out. Killing.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Killing process 16886 (systemd-nspawn) with signal SIGKILL.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Killing process 16911 (systemd) with signal SIGKILL.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Killing process 18047 (systemd-journal) with signal SIGKILL.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Main process exited, code=killed, status=9/KILL
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Killing process 18047 (systemd-journal) with signal SIGKILL.
Dec 10 22:40:40 corp1 systemd[1]: Stopped Container 'container--0'.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Unit entered failed state.
Dec 10 22:40:40 corp1 systemd[1]: container@container--0.service: Failed with result 'timeout'.
```
