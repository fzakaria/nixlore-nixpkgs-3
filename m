From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: display-manager.service restarts after nixos-rebuild switch
Date: Wed, 07 Sep 2016 09:27:16 +0000
Message-ID: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`display-manager.service` restarts after `nixos-rebuild switch`. This doesn't happen immediately but rather some time after, when I'm AFK. I'm experiencing this for more than a month.

Last time this happened after upgrading from c3d8b3f679cba37c9c820934b2adbfbb64a03431 to 202d9e29c3aeea336f9caf22285de92d120d9b7c. The reload happened in ~7 hours after nixos-rebuild and ~5 hours was away.

```
Sep 07 11:00:00 Larry slim[1006]: pam_unix(slim:session): session closed for user rasen
Sep 07 11:00:01 Larry audit[26410]: ANOM_ABEND auid=1000 uid=1000 gid=100 ses=1 pid=26410 comm="emacs" exe="/nix/store/d53n3y65jj1vwjp2wcac3gn7x7z2f2wc-emacs-24.5/bin/emacs-24.5" sig=6
Sep 07 11:00:01 Larry kernel: audit: type=1701 audit(1473235201.011:9521): auid=1000 uid=1000 gid=100 ses=1 pid=26410 comm="emacs" exe="/nix/store/d53n3y65jj1vwjp2wcac3gn7x7z2f2wc-emacs-24.5/bin/emacs-24.5" sig=6
Sep 07 11:00:01 Larry audit[1138]: ANOM_ABEND auid=1000 uid=1000 gid=100 ses=1 pid=1138 comm="xss-lock" exe="/nix/store/fpgqs8d4dizrq3j93k4vppzcglhhkykw-xss-lock-git-2014-03-02/bin/xss-lock" sig=5
Sep 07 11:00:01 Larry kernel: traps: xss-lock[1138] trap int3 ip:7f507870f023 sp:7ffe6a4768f0 error:0
Sep 07 11:00:01 Larry kernel: audit: type=1701 audit(1473235201.044:9522): auid=1000 uid=1000 gid=100 ses=1 pid=1138 comm="xss-lock" exe="/nix/store/fpgqs8d4dizrq3j93k4vppzcglhhkykw-xss-lock-git-2014-03-02/bin/xss-lock" sig=5
Sep 07 11:00:01 Larry audit[4951]: ANOM_ABEND auid=1000 uid=1000 gid=100 ses=1 pid=4951 comm="skype" exe="/nix/store/a8n2imm1gpnv4p702xb9356pnhsifrqp-skype-4.3.0.37/libexec/skype/skype" sig=6
Sep 07 11:00:01 Larry kernel: audit: type=1701 audit(1473235201.649:9523): auid=1000 uid=1000 gid=100 ses=1 pid=4951 comm="skype" exe="/nix/store/a8n2imm1gpnv4p702xb9356pnhsifrqp-skype-4.3.0.37/libexec/skype/skype" sig=6
Sep 07 11:00:02 Larry audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry kernel: audit: type=1130 audit(1473235202.050:9524): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry kernel: audit: type=1131 audit(1473235202.050:9525): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry systemd[1]: display-manager.service: Service hold-off time over, scheduling restart.
Sep 07 11:00:02 Larry audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry systemd[1]: Stopped X11 Server.
Sep 07 11:00:02 Larry kernel: audit: type=1130 audit(1473235202.263:9526): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry kernel: audit: type=1131 audit(1473235202.263:9527): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry systemd[1]: Starting X11 Server...
Sep 07 11:00:02 Larry systemd[1]: Started X11 Server.
Sep 07 11:00:02 Larry audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry kernel: audit: type=1130 audit(1473235202.279:9528): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=display-manager comm="systemd" exe="/nix/store/lamh95q185ymigm217s64x08qcmnfhvm-systemd-231/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Sep 07 11:00:02 Larry display-manager[29452]: /nix/store/xssx8irkfbzh1clm1zlkry0ww0z4zklf-xsession 'none + awesome' - none + awesome
Sep 07 11:00:02 Larry display-manager[29452]: /nix/store/xssx8irkfbzh1clm1zlkry0ww0z4zklf-xsession 'none + awesome' - none + awesome
Sep 07 11:00:02 Larry display-manager[29452]: /nix/store/qd3mcm6x4jj66jx10ni8g0fr92983dm8-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist
Sep 07 11:00:02 Larry display-manager[29452]: X.Org X Server 1.18.3
Sep 07 11:00:02 Larry display-manager[29452]: Release Date: 2016-04-04
...
```
### Steps to reproduce
1. nixos-rebuild switch
2. wait
## Technical details
- System: 16.09.git.202d9e2 (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: 17.03.git.202d9e2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18390
