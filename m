From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix evaluation of two tests
Date: Fri, 10 Aug 2018 13:51:28 +0000
Message-ID: <44870.c412088465@nixpkgs.nixlore.dev>
In-Reply-To: <44870@nixpkgs.nixlore.dev>
References: <44870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44870#issuecomment-412088465
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently waitForUnit inferferes with systemd's restarting the service. When lucky, the unit is restarted exactly when the perl script checks that the unit is alive: here is a successful run of the test:
```
yabar# [   19.885106] systemd[801]: Startup finished in 118ms.
yabar# [   20.461154] systemd[801]: Started yabar service.
yabar# [   20.462729] systemd[801]: Reached target Current graphical user session.
yabar# [   20.747167] yabar-start[857]: Please add at least one bar in the `bar-list` entry.
yabar# [   20.748808] yabar-start[857]: Exiting...
yabar: running command: journalctl -b SYSLOG_IDENTIFIER=systemd | grep 'Reached target Current graphical'
yabar: exit status 0
yabar: running command: [ -e /tmp/.X11-unix/X0 ]
yabar: exit status 0
yabar: waiting for unit ‘yabar.service’
yabar: running command: su -l bob -c $'XDG_RUNTIME_DIR=/run/user/`id -u` systemctl --user --no-pager show "yabar.service"'
yabar# [   20.935626] su[865]: Successful su for bob by root
yabar# [   20.939550] su[865]: pam_unix(su:session): session opened for user bob by (uid=0)
yabar# [   21.115810] systemd[801]: yabar.service: Service hold-off time over, scheduling restart.
yabar# [   21.119296] systemd[801]: yabar.service: Scheduled restart job, restart counter is at 1.
yabar# [   21.127598] systemd[801]: Stopped yabar service.
yabar# [   21.133216] systemd[801]: Started yabar service.
yabar# [   21.190359] su[865]: pam_unix(su:session): session closed for user bob
yabar: exit status 0
collecting coverage data
yabar: running command: test -e /sys/kernel/debug/gcov
yabar: exit status 1
syncing
yabar: running command: sync
yabar# [   21.210457] yabar-start[879]: Please add at least one bar in the `bar-list` entry.
yabar# [   21.212935] yabar-start[879]: Exiting...
yabar: exit status 0
test script finished in 29.10s
cleaning up
killing yabar (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```

Anyway, my goal is just that they evaluate.
