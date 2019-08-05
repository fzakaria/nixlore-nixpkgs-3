From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage 1/2 scripts produce unprintable log lines
Date: Mon, 05 Aug 2019 12:27:35 +0000
Message-ID: <66061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66061
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
journalctl shows only `[87B blob data]`. That is not very usefull... and looks broken.

This happens when the log line contains unprintable characters.

https://dba.stackexchange.com/a/230426

For example, we have empty lines in https://github.com/NixOS/nixpkgs/blob/4c5b6d6e53556bb98e243e3c8bbda419a9863a96/nixos/modules/system/boot/stage-2-init.sh#L24-L26
```
[root@targets-host:~]# journalctl -f -u container@target1.service 
-- Logs begin at Thu 2019-08-01 15:22:28 UTC. --
Aug 01 15:24:06 targets-host container target1[3470]: [  OK  ] Started Dnsmasq Daemon.
Aug 01 15:24:07 targets-host container target1[3470]: [  OK  ] Started Nginx Web Server.
Aug 01 15:24:07 targets-host container target1[3470]: [  OK  ] Reached target Multi-User System.
Aug 01 15:24:07 targets-host systemd[1]: Started Container 'target1'.
Aug 01 15:24:08 targets-host container target1[3470]: [2B blob data]
Aug 01 15:24:08 targets-host container target1[3470]: [1B blob data]
Aug 01 15:24:08 targets-host container target1[3470]: <<< Welcome to NixOS 19.09.git.ccc5534 (x86_64) - console >>>
Aug 01 15:24:08 targets-host container target1[3470]: [1B blob data]
Aug 01 15:24:08 targets-host container target1[3470]: Run `nixos-help` for the NixOS manual.
Aug 01 15:24:08 targets-host container target1[3470]: [1B blob data]
^C

[root@targets-host:~]# journalctl -f -u container@target1.service --all
-- Logs begin at Thu 2019-08-01 15:22:28 UTC. --
Aug 01 15:24:06 targets-host container target1[3470]: [  OK  ] Started Dnsmasq Daemon.
Aug 01 15:24:07 targets-host container target1[3470]: [  OK  ] Started Nginx Web Server.
Aug 01 15:24:07 targets-host container target1[3470]: [  OK  ] Reached target Multi-User System.
Aug 01 15:24:07 targets-host systemd[1]: Started Container 'target1'.
Aug 01 15:24:08 targets-host container target1[3470]: 
Aug 01 15:24:08 targets-host container target1[3470]: 
Aug 01 15:24:08 targets-host container target1[3470]: <<< Welcome to NixOS 19.09.git.ccc5534 (x86_64) - console >>>
Aug 01 15:24:08 targets-host container target1[3470]: 
Aug 01 15:24:08 targets-host container target1[3470]: Run `nixos-help` for the NixOS manual.
Aug 01 15:24:08 targets-host container target1[3470]: 
^C
```
**To Reproduce**
Steps to reproduce the behavior:
1. boot NixOS
2. see `journalctl`

**Expected behavior**
Log message should be helpful and not look broken.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.09.git.ccc5534 (Loris)`
command hangs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66061
