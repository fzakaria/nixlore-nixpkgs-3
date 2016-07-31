From: "basilevs" <basilevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locate: `/var/cache/locatedb': No such file or directory
Date: Sun, 31 Jul 2016 11:02:44 +0000
Message-ID: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397
X-GitHub-Login: basilevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Locate command is unable to access file database. Updatedb fails to update it.
### Steps to reproduce
- Deploy demo VM from https://nixos.org/releases/nixos/latest-ova-x86_64-linux
- Login as demo user
- elevate to root: `sudo -i`
- run `updatedb`
- run `locate etc`
### Expected

Many files from /etc/ folder are found
### Actual

Locate responds:
`locate:`/var/cache/locatedb': No such file or directory`
### Session log:

```
[demo@nixos:~]$ sudo -i
[sudo] password for demo: 

[root@nixos:~]# updatedb
/run/current-system/sw/bin/updatedb: line 278: /nix/store/l65knk24c08q0lwdcf0yyh7x6l5shhqj-findutils-4.4.2/var/locatedb.n: Read-only file system
Failed to generate /nix/store/l65knk24c08q0lwdcf0yyh7x6l5shhqj-findutils-4.4.2/var/locatedb.n

[root@nixos:~]# locate etc
locate: `/var/cache/locatedb': No such file or directory

[root@nixos:~]# ls /etc/
bashrc            issue           NIXOS          resolv.conf      subgid
dbus-1            locale.conf     nsswitch.conf  resolvconf.conf  subuid
default           localtime       os-release     rpc              sudoers
dhcpcd.duid       login.defs      pam.d          samba            sysctl.d
dhcpcd.exit-hook  machine-id      passwd         services         systemd
fonts             modprobe.d      pki            shadow           tmpfiles.d
fstab             modules-load.d  polkit-1       shells           udev
group             mtab            profile        ssh              vconsole.conf
hosts             nix             protocols      ssl              X11
inputrc           nixos           pulse          static           zoneinfo
```
## Technical details
- System: 16.0.3.1162.1425a1f (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version:  16.0.3.1162.1425a1f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17397
