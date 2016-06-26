From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Sun, 26 Jun 2016 11:18:22 +0000
Message-ID: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using nixos-unstable in a virtualbox VM via nixops, I am not able to restart dbus because it cannot load `/etc/dbus-1/system.conf`. The flle is not present:

```
$ ls -l /etc/dbus-1/
total 8
-r--r--r-- 1 root root  989 Jan  1  1970 session-local.conf
-r--r--r-- 1 root root 1093 Jan  1  1970 system-local.conf
```
### Steps to reproduce

works with release-16.03:

```
git checkout release-16.03
nixops deploy -d trivial -I nixpkgs=/path/to/nixpkgs
```

does not work with current nixos-unstable 453086a:

```
git checkout 453086a
nixops deploy -d trivial -I nixpkgs=/path/to/nixpkgs
```
## Technical details
- Guest System: `NixOS: 16.09.git.453086a (Flounder)`
- Host system: `Gentoo Base System release 2.2`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre85639.453086a`
- NixOps version: `e33c18c`
## NixOps output

```
building all machine configurations...
trace: warning: The option `boot.loader.grub.timeout' defined in `/nix/store/rknr5q5sw48f041bxscn9gdq7jncdn1i-nixops-1.4pre0_abcdef/share/nix/nixops/virtualbox-image-nixops.nix' has been renamed to `boot.loader.timeout'.
webserver> copying closure...
trivial> closures copied successfully
webserver> updating GRUB 2 menu...
webserver> activating the configuration...
webserver> setting up /etc...
webserver> reloading the following units: dbus.service
webserver> Job for dbus.service failed because the control process exited with error code.
webserver> See "systemctl status dbus.service" and "journalctl -xe" for details.
webserver> the following new units were started: httpd.service
webserver> error: unable to activate new configuration
error: activation of 1 of 1 machines failed (namely on ‘webserver’)
```
## systemctl status dbus.service

```
● dbus.service - D-Bus System Message Bus
   Loaded: loaded (/nix/store/gv4r19mlazqb7nzzyj28l468awv3km5c-dbus-1.10.8/etc/systemd/system/dbus.service; bad; vendor preset: enabled)
  Drop-In: /nix/store/b7dmswganv200acahv5ipnn5ys7craxg-system-units/dbus.service.d
           └─overrides.conf
   Active: active (running) (Result: exit-code) since Sun 2016-06-26 09:54:35 UTC; 1h 7min ago
     Docs: man:dbus-daemon(1)
  Process: 8596 ExecReload=/nix/store/gv4r19mlazqb7nzzyj28l468awv3km5c-dbus-1.10.8/bin/dbus-send --print-reply --system --type=method_call --dest=org.freedesktop.DBus / org.freedesktop.DBus.ReloadConfig (code=exited, status=1/FAILURE)
 Main PID: 447 (dbus-daemon)
   CGroup: /system.slice/dbus.service
           └─447 /nix/store/ridpx1hxllj4xs1l1dpqrdhgxx15d7q0-dbus-tools-1.8.20/bin/dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation

Jun 26 11:00:57 webserver systemd[1]: Reloading D-Bus System Message Bus.
Jun 26 11:00:57 webserver dbus[447]: [system] Unable to reload configuration: Failed to open "/etc/dbus-1/system.conf": No such file or directory
Jun 26 11:00:57 webserver dbus-send[8336]: Error org.freedesktop.DBus.Error.FileNotFound: Failed to open "/etc/dbus-1/system.conf": No such file or directory
Jun 26 11:00:57 webserver systemd[1]: dbus.service: Control process exited, code=exited status=1
Jun 26 11:00:57 webserver systemd[1]: Reload failed for D-Bus System Message Bus.
Jun 26 11:01:08 webserver systemd[1]: Reloading D-Bus System Message Bus.
Jun 26 11:01:08 webserver dbus[447]: [system] Unable to reload configuration: Failed to open "/etc/dbus-1/system.conf": No such file or directory
Jun 26 11:01:08 webserver dbus-send[8596]: Error org.freedesktop.DBus.Error.FileNotFound: Failed to open "/etc/dbus-1/system.conf": No such file or directory
Jun 26 11:01:08 webserver systemd[1]: dbus.service: Control process exited, code=exited status=1
Jun 26 11:01:08 webserver systemd[1]: Reload failed for D-Bus System Message Bus.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16514
