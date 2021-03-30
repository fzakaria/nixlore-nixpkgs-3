From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Tue, 30 Mar 2021 18:48:36 +0000
Message-ID: <23323.c810494837@nixpkgs.nixlore.dev>
In-Reply-To: <23323@nixpkgs.nixlore.dev>
References: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323#issuecomment-810494837
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is reproducible with an automounted encrypted partition that is not currently mounted, waiting for password. That makes nixos's `systemctl start` call hang:

```
$ ps auxw|grep systemctl
root     23134  0.0  0.0 231392  7744 ?        S    11:37   0:00 /nix/store/q3336lvlg6bgll43gkgw076lvvblsngk-systemd-246.6/bin/systemctl start -- basic.target bluetooth.target cryptsetup.target getty.target home-manager-tv.service local-fs.target machines.target multi-user.target network-interfaces.target network-online.target paths.target remote-fs.target slices.target smartcard.target sockets.target sound.target swap.target sysinit.target timers.target virt-guest-shutdown.target
$ systemctl list-jobs
JOB  UNIT                            TYPE  STATE
1011 cryptsetup.target               start waiting
473  systemd-cryptsetup@foo.service start running
1336 sysinit.target                  start waiting
```

Nudging that along by running `systemd-tty-ask-password-agent` as root makes the configuration switch complete.
