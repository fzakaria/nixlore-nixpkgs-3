From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant starts before wlan interface is ready
Date: Fri, 19 Feb 2016 21:17:21 +0000
Message-ID: <13136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13136
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everytime after boot, `wpa_supplicant` doesn't work. The logs give the following hint:

```
-- Reboot --
Feb 19 10:23:22 c-cube systemd[1]: Started WPA Supplicant.
Feb 19 10:23:22 c-cube wpa_supplicant[409]: Successfully initialized wpa_supplicant
Feb 19 10:23:22 c-cube wpa_supplicant[409]: Could not read interface wlp2s0 flags: No such device
Feb 19 10:23:22 c-cube wpa_supplicant[409]: nl80211: Driver does not support authentication/association or connect commands
Feb 19 10:23:22 c-cube wpa_supplicant[409]: nl80211: deinit ifname=wlp2s0 disabled_11b_rates=0
Feb 19 10:23:22 c-cube wpa_supplicant[409]: Could not read interface wlp2s0 flags: No such device
Feb 19 10:23:22 c-cube wpa_supplicant[409]: Could not read interface wlp2s0 flags: No such device
Feb 19 10:23:22 c-cube wpa_supplicant[409]: WEXT: Could not set interface 'wlp2s0' UP
Feb 19 10:23:22 c-cube wpa_supplicant[409]: wlp2s0: Failed to initialize driver interface
Feb 19 10:23:22 c-cube systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/n/a
Feb 19 10:23:22 c-cube systemd[1]: wpa_supplicant.service: Unit entered failed state.
Feb 19 10:23:22 c-cube systemd[1]: wpa_supplicant.service: Failed with result 'exit-code'.
```

It works fine after running `systemctl restart wpa_supplicant` once the system is booted, though. Any ideas on how to fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13136
