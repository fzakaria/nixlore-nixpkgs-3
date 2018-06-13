From: "ivanovsaleksejs" <ivanovsaleksejs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth fails to connect after resume
Date: Wed, 13 Jun 2018 05:41:31 +0000
Message-ID: <41912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41912
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After suspend-resume I'm trying to connect via blueman-manager but I'm getting an error:
```fail (/nix/store/39x33f2aw9jp5387wighw6z7790xzxjy-blueman-2.0.4/lib/python2.7/site-packages/blueman/gui/manager/ManagerDeviceMenu.py:124)
fail org.freedesktop.DBus.Python.blueman.bluez.errors.DBusFailedError: DBusFailedError: Resource temporarily unavailable
 
/nix/store/39x33f2aw9jp5387wighw6z7790xzxjy-blueman-2.0.4/lib/python2.7/site-packages/blueman/gui/manager/ManagerProgressbar.py:165: Warning: Source ID 403 was not found when attempting to remove it
  GObject.source_remove(self.gsource)
```
After I run `systemctl restart bluetooth` I can connect again.

### Steps to reproduce
1) Enable bluetooth;
2) Suspend and resume;
3) Try to connect.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.44, NixOS, 18.03.132645.43c77db3aa5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132645.43c77db3aa5"`
 - channels(aleksejs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41912
