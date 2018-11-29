From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Direct firmware load for dvb-usb-terratec-htc-stick-drxk.fw failed with error -2
Date: Thu, 29 Nov 2018 08:37:28 +0000
Message-ID: <51215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51215
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My DVB-C USB stick has worked thus far but it recently stopped working. I found the following error ("Direct firmware load for dvb-usb-terratec-htc-stick-drxk.fw failed with error -2"):

```
$ sudo dmesg | grep dvb
[  154.412133] em28xx 1-3:1.0: dvb set to isoc mode.
[  154.981584] em28xx 1-3:1.0: Direct firmware load for dvb-usb-terratec-htc-stick-drxk.fw failed with error -2
[  154.981586] drxk: Could not load firmware file dvb-usb-terratec-htc-stick-drxk.fw.
[  154.981728] drxk: Copy dvb-usb-terratec-htc-stick-drxk.fw to your hotplug directory!
[  155.323855] dvbdev: DVB: registering new adapter (1-3:1.0)
[  155.325329] em28xx: Registered (Em28xx dvb Extension) extension
[580017.798728] em28xx 1-3:1.0: dvb set to isoc mode.
[580018.284562] em28xx 1-3:1.0: Direct firmware load for dvb-usb-terratec-htc-stick-drxk.fw failed with error -2
[580018.284565] drxk: Could not load firmware file dvb-usb-terratec-htc-stick-drxk.fw.
[580018.284569] drxk: Copy dvb-usb-terratec-htc-stick-drxk.fw to your hotplug directory!
[580018.584300] dvbdev: DVB: registering new adapter (1-3:1.0)
```

I unplugged and plugged the stick back, that's why you can see the two similar sections.

Any ideas how to fix this?

EDIT: Rebooting didn't help.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b"`
 - channels(jluttine): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51215
