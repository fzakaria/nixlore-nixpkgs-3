From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audit still outputs messages after being disabled
Date: Wed, 29 Jun 2016 07:20:07 +0000
Message-ID: <16590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16590
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `security.audit.enable = false` is used, audit still outputs messages to the journal and dmesg.

Journal:

```
Jun 29 09:04:34 myhost audit[1683]: SECCOMP auid=1000 uid=1000 gid=1000 ses=1 pid=1683 comm="chromium" exe="/nix/store/bc7wghsaam5synw1s74m8aqw2y9lb9j6-chromium-51.0.2704.63/libexec/chromium/chromium" sig=0 arch=
Jun 29 09:04:34 myhost audit[1685]: SECCOMP auid=1000 uid=1000 gid=1000 ses=1 pid=1685 comm="chromium" exe="/nix/store/bc7wghsaam5synw1s74m8aqw2y9lb9j6-chromium-51.0.2704.63/libexec/chromium/chromium" sig=0 arch=
```

Dmesg:

```
[  732.472688] audit: type=1326 audit(1467184112.529:264): auid=1000 uid=1000 gid=1000 ses=1 pid=1736 comm="chromium" exe="/nix/store/bc7wghsaam5synw1s74m8aqw2y9lb9j6-chromium-51.0.2704.63/libexec/chromium/chromium" sig=0 arch=c000003e syscall=273 compat=0 ip=0x7f6d5bc87684 code=0x50000
[  769.465493] audit: type=1326 audit(1467184149.523:265): auid=1000 uid=1000 gid=1000 ses=1 pid=1739 comm="chromium" exe="/nix/store/bc7wghsaam5synw1s74m8aqw2y9lb9j6-chromium-51.0.2704.63/libexec/chromium/chromium" sig=0 arch=c000003e syscall=273 compat=0 ip=0x7f6d5bc87684 code=0x50000
[  769.465669] audit: type=1326 audit(1467184149.523:266): auid=1000 uid=1000 gid=1000 ses=1 pid=1740 comm="chromium" exe="/nix/store/bc7wghsaam5synw1s74m8aqw2y9lb9j6-chromium-51.0.2704.63/libexec/chromium/chromium" sig=0 arch=c000003e syscall=273 compat=0 ip=0x7f6d5bc87684 code=0x50000
```

Option is disabled:

``` bash
$ nixos-option security.audit.enable
Value:
false
```

Daemon is not running:

``` bash
$ sudo systemctl status auditd.service 
● auditd.service
   Loaded: not-found (Reason: No such file or directory)
   Active: inactive (dead)
```

No audit daemon process is running, only the kernel process:

``` bash
$ ps aux | grep audit
root       503  0.0  0.0      0     0 ?        S    08:56   0:00 [kauditd]
me        1767  0.0  0.0 117036  2220 pts/2    S+   09:12   0:00 grep --color=always audit
```

I encountered #13710 and tried to disable audit so that I wouldn't get all the messages chromium outputs. That's how I found this problem.

It seems audit is being worked on right now in #11864.
### Steps to reproduce
1. Add `security.audit.enable = false;` to your `/etc/nixos/configuration.nix`
2. Run `sudo nixos-rebuild switch`
3. Reboot
## Technical details
- System: NixOS 16.03 (Linux 4.4.11 x86_64)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.909.f199be0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16590
