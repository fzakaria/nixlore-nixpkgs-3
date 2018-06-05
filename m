From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable NixOS service modem-manager
Date: Tue, 05 Jun 2018 09:17:33 +0000
Message-ID: <41055.c394640702@nixpkgs.nixlore.dev>
In-Reply-To: <41055@nixpkgs.nixlore.dev>
References: <41055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41055#issuecomment-394640702
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks for investigation! It happens to be some shitty misunderstanding.

`modemmanager` package has following files:
```
$ ls -l /nix/store/gk6h88clacdzqyq8zb7d24pp92blwn45-modem-manager-1.7.990/etc/systemd/system/
total 8
lrwxrwxrwx 1 root root 106 Jan  1  1970 dbus-org.freedesktop.ModemManager1.service -> /nix/store/gk6h88clacdzqyq8zb7d24pp92blwn45-modem-manager-1.7.990/etc/systemd/system/modem-manager.service
-r--r--r-- 1 root root 461 Jan  1  1970 modem-manager.service
```
So, there are 2 services, one is a symlink to another.

We have then following situation in `/etc/systemd/system`:
```
$ ls -l /etc/systemd/system/ | grep -i modem
lrwxrwxrwx 1 root root  127 Jan  1  1970 dbus-org.freedesktop.ModemManager1.service -> /nix/store/gk6h88clacdzqyq8zb7d24pp92blwn45-modem-manager-1.7.990/etc/systemd/system/dbus-org.freedesktop.ModemManager1.service
lrwxrwxrwx 1 root root    9 Jan  1  1970 modem-manager.service -> /dev/null
```
Again, 2 services, but they don't link one to another now! NixOS properly masked `modem-manager.service` by pointing it to `/dev/null`, but the other still points to a symlink to a proper service inside `modemmanager` package.

What makes things especially bad is that systemd chooses name `ModemManager`, based of final service symlink target `modem-manager.service`. But which one does systemd starts?
```
May 23 20:32:33 station dbus[784]: [system] Activating via systemd: service name='org.freedesktop.ModemManager1' unit='dbus-org.freedesktop.ModemManager1.service'
May 23 20:32:33 station ModemManager[1717]: <info>  ModemManager (version 1.7.990) starting in system bus...
May 23 20:32:33 station dbus[784]: [system] Successfully activated service 'org.freedesktop.ModemManager1'
May 23 20:32:36 station ModemManager[1717]: <info>  Couldn't check support for device '/sys/devices/pci0000:00/0000:00:1d.2/0000:04:00.0': not supported by any plugin
May 23 20:32:36 station ModemManager[1717]: <info>  Couldn't check support for device '/sys/devices/pci0000:00/0000:00:1d.3/0000:05:00.0': not supported by any plugin
```
-----

So, there are two solutions to this problem. One is disable 2 services:
```
  systemd.services.modem-manager.enable = false;
  systemd.services."dbus-org.freedesktop.ModemManager1".enable = false;
```
Another is to fix package:
https://github.com/NixOS/nixpkgs/blob/c6882b2cf9fa13579f64d5c33cbc071fa5d5e884/pkgs/tools/networking/modem-manager/default.nix#L41-L55

But I don't know how...
