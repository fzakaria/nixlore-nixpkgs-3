From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-vconsole-setup.service seems to get started after every switch
Date: Tue, 18 Apr 2017 19:03:51 +0000
Message-ID: <23118.c294947839@nixpkgs.nixlore.dev>
In-Reply-To: <23118@nixpkgs.nixlore.dev>
References: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118#issuecomment-294947839
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have something to do with `sysinit.target` being started (reached?) during `nixos-rebuild switch`, here's what I'm seeing with `dbus-monitor --system`:
```
signal time=1492539496.521781 sender=:1.1 -> destination=(null destination) serial=18151 path=/org/freedesktop/systemd1; interface=org.freedesktop.systemd1.Manager; member=JobNew
   uint32 9617
   object path "/org/freedesktop/systemd1/job/9617"
   string "sysinit.target"

...

signal time=1492539496.521803 sender=:1.1 -> destination=(null destination) serial=18155 path=/org/freedesktop/systemd1; interface=org.freedesktop.systemd1.Manager; member=JobNew
   uint32 9648
   object path "/org/freedesktop/systemd1/job/9648"
   string "systemd-vconsole-setup.service"
```
and `systemd-vconsole-setup.service` being its dependency:

<pre>
$ systemctl list-dependencies sysinit.target
sysinit.target
● ├─dev-hugepages.mount
● ├─dev-mqueue.mount
● ├─firewall.service
● ├─kmod-static-nodes.service
**● ├─sys-fs-fuse-connections.mount**
**● ├─sys-kernel-config.mount**
● ├─sys-kernel-debug.mount
● ├─systemd-ask-password-console.path
**● ├─systemd-binfmt.service**
● ├─systemd-journal-catalog-update.service
● ├─systemd-journal-flush.service
● ├─systemd-journald.service
● ├─systemd-modules-load.service
● ├─systemd-random-seed.service
● ├─systemd-sysctl.service
● ├─systemd-timesyncd.service
● ├─systemd-tmpfiles-setup.service
● ├─systemd-udev-trigger.service
● ├─systemd-udevd.service
● ├─systemd-update-utmp.service
**● └─systemd-vconsole-setup.service**
</pre>

All of the entries highlighted in bold are in `inactive (dead)` state and it looks like systemd is trying to start them all.

**EDIT**: forgot to mention - all the failed services apart from `systemd-vconsole-setup.service` aren't starting as they conditionally rely on certain files / directories being present that don't exist on my system.
