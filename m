From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timesyncd state directory issue
Date: Sun, 23 Jun 2019 13:03:24 +0000
Message-ID: <63688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63688
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading from 19.03 to unstable on aarch64 (RPI3B+) systemd-timesyncd would not start anymore through the systemd-timesyncd.service unit. Starting it manually still works.


```
Jan 01 01:00:16 prusa systemd[1]: Starting Network Time Synchronization...
Jan 01 01:00:16 prusa systemd[658]: systemd-timesyncd.service: Failed to set up special execution directory in /var/lib: Not a directory
Jan 01 01:00:16 prusa systemd[658]: systemd-timesyncd.service: Failed at step STATE_DIRECTORY spawning /nix/store/1vsy3mgiaz1pdrdzk89ih4snivjpmkz7-systemd-242/lib/systemd/systemd-timesyncd: Not a directory
Jan 01 01:00:16 prusa systemd[1]: systemd-timesyncd.service: Main process exited, code=exited, status=238/STATE_DIRECTORY
Jan 01 01:00:16 prusa systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
Jan 01 01:00:16 prusa systemd[1]: Failed to start Network Time Synchronization.
```

@andir @flokli 

### Steps to reproduce

No custom configuration, just rebuild with nixos-unstable on aarch64.

## Technical detail

```
system: "aarch64-linux", multi-user?: yes, version: nix-env (Nix) 2.2.2, channels(root): "nixos-19.09pre183392.83ba5afcc96", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

```
# systemctl cat systemd-timesyncd
# /nix/store/1vsy3mgiaz1pdrdzk89ih4snivjpmkz7-systemd-242/example/systemd/system/systemd-timesyncd.service
#  SPDX-License-Identifier: LGPL-2.1+
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Network Time Synchronization
Documentation=man:systemd-timesyncd.service(8)
ConditionCapability=CAP_SYS_TIME
ConditionVirtualization=!container
DefaultDependencies=no
After=systemd-remount-fs.service systemd-sysusers.service
Before=time-set.target sysinit.target shutdown.target
Conflicts=shutdown.target
Wants=time-set.target time-sync.target

[Service]
AmbientCapabilities=CAP_SYS_TIME
CapabilityBoundingSet=CAP_SYS_TIME
ExecStart=!!/nix/store/1vsy3mgiaz1pdrdzk89ih4snivjpmkz7-systemd-242/lib/systemd/systemd-timesyncd
LockPersonality=yes
MemoryDenyWriteExecute=yes
NoNewPrivileges=yes
PrivateDevices=yes
PrivateTmp=yes
ProtectControlGroups=yes
ProtectHome=yes
ProtectHostname=yes
ProtectKernelModules=yes
ProtectKernelTunables=yes
ProtectSystem=strict
Restart=always
RestartSec=0
RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6
RestrictNamespaces=yes
RestrictRealtime=yes
RestrictSUIDSGID=yes
RuntimeDirectory=systemd/timesync
StateDirectory=systemd/timesync
SystemCallArchitectures=native
SystemCallErrorNumber=EPERM
SystemCallFilter=@system-service @clock
Type=notify
User=systemd-timesync
WatchdogSec=3min

[Install]
WantedBy=sysinit.target
Alias=dbus-org.freedesktop.timesync1.service

# /nix/store/cvx4m6zr6vm7sq6l2s6ikz4h8k21m8j6-system-units/systemd-timesyncd.service.d/overrides.conf
[Unit]
X-Restart-Triggers=/nix/store/ynq5694asx2ls1xv3qzrmq6ix8sz7mfw-etc-timesyncd.conf

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/c8vaf64n7df2ajm3am63ic31ndvscb8z-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/45qngjhkziscswfjpzp4lsmaxlff7v2q-coreutils-8.31/bin:/nix/store/pg2ldnp4c5irh74p7kqpqxvnsnb6ips1-findutils-4.6.0/bin:/nix/store/ka8mp6n5j8s86w2rrc72q4iixxrczwnx-gnugrep-3.3/bin:/nix/store/4dw5y9i9vjcjvi14xd8dqp7dl2dr39pn-gnused-4.7/bin:/nix/store/1vsy3mgi>
Environment="TZDIR=/nix/store/9pcv9z9vf4mj828d4hpkk7wmxf5hv7i7-tzdata-2019a/share/zoneinfo"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63688
