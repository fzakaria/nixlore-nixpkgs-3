From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant does not start automatically
Date: Tue, 18 Oct 2016 14:30:43 +0000
Message-ID: <19650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19650
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setting `networking.wireless.enable = true` does not cause wpa_supplicant to start automatically on `master`. It does start automatically on `release-16.09`. The unit file has changed from:

```
[Unit]
After=network-interfaces.target
Description=WPA Supplicant

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/8sl4c7fbfyiscacpf53nza0c8cx2db88-glibc-locales-2.24/lib/locale/locale-archive"
Environment="PATH=/nix/store/y88g8a3f1hnnsdhgawa3dj9xdb1izjyc-wpa_supplicant-2.5/bin:/nix/store/8rn45r9ndfq5h7mx58r35p2szky5ja6n-coreutils-8.25/bin:/nix/store/gjm2wjh8m72ch3ikiznn4v40h9mvpfks-findutils-4.6.0/bin:/nix/store/h9aqgpgspgjhygj63wpncfzvz5ys851n-gnugrep-2.25/bin:/nix/store/1awgi4ba6ymlzib2l7bxa13i17nq27d0-gnused-4.2.2/bin:/nix/store/3c1anqf9zp02jpxappm01f9wrfz80lgv-systemd-231/bin:/nix/store/y88g8a3f1hnnsdhgawa3dj9xdb1izjyc-wpa_supplicant-2.5/sbin:/nix/store/8rn45r9ndfq5h7mx58r35p2szky5ja6n-coreutils-8.25/sbin:/nix/store/gjm2wjh8m72ch3ikiznn4v40h9mvpfks-findutils-4.6.0/sbin:/nix/store/h9aqgpgspgjhygj63wpncfzvz5ys851n-gnugrep-2.25/sbin:/nix/store/1awgi4ba6ymlzib2l7bxa13i17nq27d0-gnused-4.2.2/sbin:/nix/store/3c1anqf9zp02jpxappm01f9wrfz80lgv-systemd-231/sbin"
Environment="TZDIR=/nix/store/bb2njjq32bh1wl2nl1zss0i8w1w2jgrz-tzdata-2016f/share/zoneinfo"



ExecStart=/nix/store/kxl5y1q55f2bnc11cvchqirs2ppgc9a9-unit-script/bin/wpa_supplicant-start
```

to

```
[Unit]
After=network.target
Description=WPA Supplicant

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/34p4w8vaf3jbmcka4dd64dzpw04n7p6m-glibc-locales-2.24/lib/locale/locale-archive"
Environment="PATH=/nix/store/hzmyiqiwnbnnc0wlif97a786jrpfmvvn-wpa_supplicant-2.5/bin:/nix/store/ip4rh8n3p6ajnnf584wm2qj2x3ak73i8-coreutils-8.25/bin:/nix/store/q0i599nx8am6caqrracfsp7ka6pb8ry0-findutils-4.6.0/bin:/nix/store/69xxzdd7dd1g8b4zv1pa3hhrprj2wd89-gnugrep-2.25/bin:/nix/store/7657ib4q6ybxdy8w70cgyvb2cpn7nd3g-gnused-4.2.2/bin:/nix/store/ii8m74pjk4dhay6sq8q30p8g3r6hv4ck-systemd-231/bin:/nix/store/hzmyiqiwnbnnc0wlif97a786jrpfmvvn-wpa_supplicant-2.5/sbin:/nix/store/ip4rh8n3p6ajnnf584wm2qj2x3ak73i8-coreutils-8.25/sbin:/nix/store/q0i599nx8am6caqrracfsp7ka6pb8ry0-findutils-4.6.0/sbin:/nix/store/69xxzdd7dd1g8b4zv1pa3hhrprj2wd89-gnugrep-2.25/sbin:/nix/store/7657ib4q6ybxdy8w70cgyvb2cpn7nd3g-gnused-4.2.2/sbin:/nix/store/ii8m74pjk4dhay6sq8q30p8g3r6hv4ck-systemd-231/sbin"
Environment="TZDIR=/nix/store/nhd05i2h2gfyvih5fvsqx03rarq0g43f-tzdata-2016f/share/zoneinfo"



ExecStart=/nix/store/nrlza9n558a8q90r8y5rvmzm85if8xya-unit-script/bin/wpa_supplicant-start
```

The relevant change appears to be changing `After=network-interfaces.target` to `After=network.target`. I don't know what this does, or what this is supposed to do, but the effect seems to be that it stops wpa_supplicant from starting.
## Technical details
- Nixpkgs version: 1f9d546

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19650
