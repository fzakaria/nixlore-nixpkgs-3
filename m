From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant service not started
Date: Sun, 09 Oct 2016 23:34:05 +0000
Message-ID: <19409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19409
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just switched from a 16.09 system onto a build from master.
After rebooting, `wpa_supplicant` does not connect me to my WiFi.
There does not even seem to be an attempt to start it.

This is output from **16.09**:

```
~> systemctl | grep wpa
wpa_supplicant.service    loaded active running   WPA Supplicant
```

**17.03.git**:

```
~> systemctl | grep wpa
exit 1
~> systemctl status wpa_supplicant.service
● wpa_supplicant.service - WPA Supplicant
   Loaded: loaded (/nix/store/ac45kz2svv1xfyliarwckd6ym7z77857-unit-wpa_supplicant.service/wpa_supplicant.service; st
   Active: inactive (dead)
exit 3
```

Note that restarting the service will connect me to my WiFi:

```
~> systemctl status wpa_supplicant.service                 
● wpa_supplicant.service - WPA Supplicant
   Loaded: loaded (/nix/store/ac45kz2svv1xfyliarwckd6ym7z77857-unit-wpa_supplicant.service/wpa_supplicant.service; static; vendor preset: enabled)
   Active: active (running) since Sun 2016-10-09 19:24:23 EDT; 7min ago
 Main PID: 1507
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/wpa_supplicant.service
           └─1507 wpa_supplicant -s -u -Dnl80211,wext -c /nix/store/9664kfvy9mr0bbfbs28dgak3gn6fzd3c-wpa_supplicant.conf -iwlp1s0
```
### Steps to reproduce
- `nixos-rebuild boot --upgrade -I nixpkgs=/home/nequi/dev/nixpkgs`
- Reboot
## Technical details
- System: 17.03.git.48907cb (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre93234.2e255a2"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19409
