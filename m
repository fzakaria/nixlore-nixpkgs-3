From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd syslog-ng service fails to activate
Date: Fri, 04 Nov 2016 13:16:00 +0000
Message-ID: <20153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20153
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm upgrading my systems from NixOS 16.03 to 16.09 and I'm trying to get syslog-ng working again. It's currently configured as:

```nix
{ syslog-ng.enable = true; }
```

The issue is that systemd is not noticing that syslog-ng has started:

```
Nov 04 12:47:08 mymachine systemd[1]: syslog-ng.service: Start operation timed out. Terminating.
Nov 04 12:47:08 mymachine systemd[1]: Failed to start syslog-ng daemon.
Nov 04 12:47:08 mymachine systemd[1]: syslog-ng.service: Unit entered failed state.
Nov 04 12:47:08 mymachine systemd[1]: syslog-ng.service: Failed with result 'timeout'.
Nov 04 12:47:08 mymachine systemd[1]: syslog-ng.service: Service hold-off time over, scheduling restart.
```

I do see that syslog-ng is running:

```
# ps -AH a | grep syslog
/nix/store/kag473gb3w8zaqw09qkgsjg2qn4ra5zc-syslog-ng-3.6.2/sbin/syslog-ng --foreground --module-path=/nix/store/kag473gb3w8zaqw09qkgsjg2qn4ra5zc-syslog-ng-3.6.2/lib/syslog-ng --cfgfile=/nix/store/8f9npiv1fyc487haxj0ff957ag7zqzld-syslog-ng.conf --control=/run/syslog-ng/syslog-ng.ctl --persist-file=/var/syslog-ng/syslog-ng.persist --pidfile=/run/syslog-ng/syslog-ng.pid
```

Note that the systemd syslog-ng service is [configured](https://github.com/NixOS/nixpkgs/blob/release-16.09/nixos/modules/services/logging/syslog-ng.nix#L87) with `Type = "notify";` This [means](https://www.freedesktop.org/software/systemd/man/systemd.service.html#Type=) that syslog-ng should notify systemd when it has started up. My current hypotheses is that with the systemd upgrade to 231 something in the notification protocol has changed causing the syslog-ng notification to fail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20153
