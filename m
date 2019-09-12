From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blueman shows a cryptic warning on startup (xfce)
Date: Thu, 12 Sep 2019 15:26:28 +0000
Message-ID: <68591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68591
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Blueman-applet shows the warning `org.freedesktop.DBus.Error.ServiceUnknown: The name org.blueman.Mechanism was not provided by any .service files` in a pop-up on startup. It can't seem to transfer files, possibly because of this? Launching it in the terminal we see where this error occurs:
```
_on_obex_owner_changed (/nix/store/n7bv7hfy77fszn8cy7kww9vb5xa88mpw-blueman-2.0.8/lib/python3.7/site-packages/blueman/plugins/applet/TransferService.py:172)
obex owner changed: :1.3 
ERROR:dbus.proxies:Introspect error on org.blueman.Mechanism:/: dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name org.blueman.Mechanism was not provided by any .service files
```
**To Reproduce**
Steps to reproduce the behavior:
1.   `hardware.bluetooth.enable = true;`
2.   `nix-env -i blueman`
3.  `blueman-applet`

**Expected behavior**
blueman-applet should start without showing the weird warning message which might be the reason why sending files does not work

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.11, NixOS, 19.09pre191617.4e60699fa72 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre191617.4e60699fa72, nixpkgs-19.09pre191265.c4adeddb5f8"`
 - channels(earendil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: blueman
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68591
