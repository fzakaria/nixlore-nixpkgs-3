From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaylink: systemd-udev-settle.service timeout
Date: Sat, 08 Dec 2018 00:02:33 +0000
Message-ID: <51684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51684
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After enabling `services.xserver.videoDrivers = ["displaylink"];` and restarting my computer, `systemd-udev-settle.service` will timeout after 120 secounds, where it normally will boot without problems.

If I disconnect my Lenovo USB 3.0 Dock and restart, there is no problem at all.


### Steps to reproduce
Enable displaylink in videoDrivers, connect USB 3.0 DIsplaylink device, reboot, wait until udev-settle times out...

## Technical details
This is a timeout I get from `journalctl -b` which is my Displaylink device...

```
systemd-udevd[471]: seq 1504 '/devices/pci0000:00/0000:00:14.0/usb4/4-3/4-3.1/4-3.1:1.0' is taking a long time
systemd[1]: systemd-udevd.service: Got notification message from PID 471 (WATCHDOG=1)
systemd[1]: Received SIGCHLD from PID 470 (udevadm).
systemd[1]: Child 470 (udevadm) died (code=exited, status=1/FAILURE)
systemd[1]: systemd-udev-settle.service: Child 470 belongs to systemd-udev-settle.service.
systemd[1]: systemd-udev-settle.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: systemd-udev-settle.service: Failed with result 'exit-code'.
systemd[1]: systemd-udev-settle.service: Changed start -> failed
systemd[1]: Sent message type=signal sender=org.freedesktop.systemd1 destination=n/a path=/org/freedesktop/systemd1 interface=org.freedesktop.DBus.Properties member=PropertiesChanged cookie=369 reply_cookie=0 si>
systemd[1]: systemd-udev-settle.service: Job systemd-udev-settle.service/start finished, result=failed
audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-udev-settle comm="systemd" exe="/nix/store/7j4j6z5w6bpfj75krglxbma8wh78f6j3-systemd-239/lib/systemd/systemd" hostname=? addr=?>
systemd[1]: Failed to start udev Wait for Complete Device Initialization.
systemd[1]: Sent message type=signal sender=org.freedesktop.systemd1 destination=n/a path=/org/freedesktop/systemd1 interface=org.freedesktop.systemd1.Manager member=JobRemoved cookie=370 reply_cookie=0 signatur>
systemd[1]: systemd-udev-settle.service: Unit entered failed state.
```

I have tried using the latest `Displaylink 4.4.24`, by cloning `nixpkgs`, modifying it and running `sudo nixos-rebuild -I nixpkgs=$HOME/nixpkgs boot`

I've tried getting more information from udevadm, but no dice... I really have NO clue, where to go on from here on out...

It works flawlessly on Ubuntu 16.04 LTS (same machine and device).

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.86, NixOS, 19.03.git.ca3f089 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51684
