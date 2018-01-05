From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl --user does not work
Date: Fri, 05 Jan 2018 09:45:08 +0000
Message-ID: <33451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33451
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`systemctl --user status                                                                                   ~
Failed to read server status: Process org.freedesktop.systemd1 exited with status 1
 systemctl --user status                                                                                   ~
Failed to read server status: Process org.freedesktop.systemd1 exited with status 1
`
Log entry in journalctl -xe:

`-- Reboot --
Jan 05 10:15:30 dagNix pulseaudio[982]: GetManagedObjects() failed: org.freedesktop.DBus.Error.ServiceUnknown: The name org.bluez was not provided by any .service files
Jan 05 10:15:30 dagNix xsession[937]: 26
Jan 05 10:15:30 dagNix xsession[937]: Failed to import environment: Process org.freedesktop.systemd1 exited with status 1
Jan 05 10:15:30 dagNix xsession[937]: Failed to start graphical-session.target: Process org.freedesktop.systemd1 exited with status 1
Jan 05 10:15:30 dagNix xsession[937]: See user logs and 'systemctl --user status graphical-session.target' for details.`

Also the startup of the xserver takes a lot of time, after slim accepts the password.

### Steps to reproduce
- Log in to system

## Technical details
### NixOS details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
 - nix-channel: `https://nixos.org/channels/nixos-unstable`

### Device details
 - device: `20DLCTO1WW ThinkPad S1 Yoga 12`
 - cpu: `Intel(R) Core(TM) i7-5500U CPU @ 2.40GHz`
 - gpu: `Intel Corporation HD Graphics 5500 (rev 09)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33451
