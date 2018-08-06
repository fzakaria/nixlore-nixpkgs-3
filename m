From: "zhangyoufu" <zhangyoufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtual interface inside container is not created
Date: Mon, 06 Aug 2018 09:55:06 +0000
Message-ID: <44545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44545
X-GitHub-Login: zhangyoufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[network-interface.nix](https://github.com/NixOS/nixpkgs/blob/6820e2f0dd16104961d6fc7e8e38846807159c4e/nixos/modules/tasks/network-interfaces.nix#L1056-L1058) is expecting network devices are already prepared for container. While virtual interfaces are not exists when trying to bring them up.

(This issue is not related to `.enableTun` option, the tun interface is not created at all)

### Steps to reproduce

```
[root@host:~]# nixos-container create foo --config 'networking.firewall.enable=false; networking.interfaces.tun0 = { virtual = true; };'
host IP is 10.233.1.1, container IP is 10.233.1.2
trace: warning: You don't have `system.stateVersion` explicitly set. Expect things to break.
these derivations will be built:
...

[root@host:~]# nixos-container start foo

[root@host:~]# nixos-container root-login foo

[root@foo:~]# systemctl status
● foo
    State: degraded
     Jobs: 0 queued
   Failed: 1 units
    Since: Mon 2018-08-06 09:42:28 UTC; 21s ago
   CGroup: /
           ├─init.scope
           │ └─1 systemd
           └─system.slice
             ├─systemd-journald.service
             │ └─223 /nix/store/3xgvh1fjc6p586425c3annc03xhzx9is-systemd-238/lib/systemd/systemd-journald
             ├─console-getty.service
             │ └─288 agetty --login-program /nix/store/590id60kl4m0gkpnsbgias07c0zhndks-shadow-4.5/bin/login --noclear --keep-baud console 115200,38400,9600 vt220
             ├─nscd.service
             │ └─242 nscd
             ├─dbus.service
             │ └─263 /nix/store/rygki7nsvvhm3cdqwzblynafgn7b46dy-dbus-1.12.8/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
             └─systemd-logind.service
               └─257 /nix/store/3xgvh1fjc6p586425c3annc03xhzx9is-systemd-238/lib/systemd/systemd-logind

[root@foo:~]# systemctl list-units --state=failed
  UNIT                      LOAD   ACTIVE SUB    DESCRIPTION
● network-link-tun0.service loaded failed failed Link configuration of tun0

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.

1 loaded units listed. Pass --all to see loaded but inactive units, too.
To show all installed unit files use 'systemctl list-unit-files'.

[root@foo:~]# journalctl -u network-link-tun0.service
-- Logs begin at Mon 2018-08-06 09:42:29 UTC, end at Mon 2018-08-06 09:42:43 UTC. --
Aug 06 09:42:29 foo systemd[1]: Starting Link configuration of tun0...
Aug 06 09:42:29 foo network-link-tun0-start[230]: Configuring link...
Aug 06 09:42:29 foo network-link-tun0-start[230]: bringing up interface... Cannot find device "tun0"
Aug 06 09:42:29 foo systemd[1]: network-link-tun0.service: Main process exited, code=exited, status=1/FAILURE
Aug 06 09:42:29 foo network-link-tun0-start[230]: failed
Aug 06 09:42:29 foo systemd[1]: network-link-tun0.service: Failed with result 'exit-code'.
Aug 06 09:42:29 foo systemd[1]: Failed to start Link configuration of tun0.

[root@foo:~]# systemctl cat network-link-tun0.service
# /nix/store/644ji2chxcm6fnzx80sypac94psjqklj-unit-network-link-tun0.service/network-link-tun0.service
[Unit]
After=network-pre.target
Before=network-interfaces.target
Description=Link configuration of tun0

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/yszsdn1zxm5pb7mmc39rl7v0z57vwjck-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/vr3qi79lvzh2gs5922j93025ll75kdas-iproute2-4.17.0/bin:/nix/store/nvm4kdwk2jf8xsg4xdqmvcnjmhy8h4gw-coreutils-8.29/bin:/nix/store/5yl80a6mvrvs7qjpacv2w8hf>
Environment="TZDIR=/nix/store/2g139s26shqha9vmp67bk5f0zz6hjwz3-tzdata-2018e/share/zoneinfo"



ExecStart=/nix/store/1ik7mhxm9yyzqyr7rcgppx57zm77xn09-unit-script/bin/network-link-tun0-start
RemainAfterExit=true
Type=oneshot
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44545
