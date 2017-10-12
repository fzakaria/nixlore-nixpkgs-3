From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Thu, 12 Oct 2017 12:40:16 +0000
Message-ID: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS 17.09 machines, initial SSH connections after boot are delayed for exactly 25 seconds.

I think this is a regression from 17.03, I didn't observe it there.

`journalctl --boot --unit sshd`

```
Oct 12 12:20:22.652948 gluster-cluster-1 sshd[726]: Server listening on 0.0.0.0 port 22.
Oct 12 12:20:22.653218 gluster-cluster-1 sshd[726]: Server listening on :: port 22.
Oct 12 12:20:22.995019 gluster-cluster-1 sshd[766]: Accepted publickey for root from 1.2.3.4 port 52664 ssh2: RSA SHA256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
Oct 12 12:20:22.997136 gluster-cluster-1 sshd[766]: pam_unix(sshd:session): session opened for user root by (uid=0)
# 25 seconds pass
Oct 12 12:20:48.022631 gluster-cluster-1 sshd[766]: pam_systemd(sshd:session): Failed to create session: Connection timed out
Oct 12 12:20:51.050106 gluster-cluster-1 sshd[1238]: Accepted publickey for root from 1.2.3.4 port 52266 ssh2: RSA SHA256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
```

The error here is `pam_systemd(sshd:session): Failed to create session: Connection timed out`.

This issue has been observed in Debian in two places but results were inconclusive:

* https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=793814
* https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=770135

And a systemd bug report that also doesn't really suggest what to do:

* https://github.com/systemd/systemd/issues/2863

There is some talk about dbus in it though, and I noticed that on my machines:

```
# systemctl list-unit-files --user
UNIT FILE                    STATE   
dbus.service                 indirect
systemd-exit.service         static  
dbus.socket                  disabled
basic.target                 static  
bluetooth.target             static  
busnames.target              static  
default.target               static  
exit.target                  static  
graphical-session-pre.target static  
graphical-session.target     static  
paths.target                 static  
printer.target               static  
shutdown.target              static  
smartcard.target             static  
sockets.target               static  
sound.target                 static  
timers.target                static  

17 unit files listed.
```

Note that dbus is `disabled` (and red in my terminal). However, it is the same on my 17.03 machine where I don't have this problem.

I've already tried `UseDNS no` for sshd but that doesn't change anything.

### Steps to reproduce

## Technical details

* System: NixOS deployed with NixOps (nixpkgs commit below)
* Nixpkgs version: `release-17.09` (commit `dea58ce228e6f9686773745024eb844d8dc39fc3`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30348
