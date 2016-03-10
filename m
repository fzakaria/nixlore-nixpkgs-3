From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant starts before wlan interface is ready
Date: Thu, 10 Mar 2016 18:17:13 +0000
Message-ID: <13136.c194985213@nixpkgs.nixlore.dev>
In-Reply-To: <13136@nixpkgs.nixlore.dev>
References: <13136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13136#issuecomment-194985213
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I'm still getting:

```
-- Reboot --
Mar 09 15:35:13 c-cube systemd[1]: Started WPA Supplicant.
Mar 09 15:35:13 c-cube wpa_supplicant[705]: Successfully initialized wpa_supplicant
Mar 09 15:35:13 c-cube wpa_supplicant[705]: Could not read interface wlp2s0 flags: No such device
Mar 09 15:35:13 c-cube wpa_supplicant[705]: nl80211: Driver does not support authentication/association or connect commands
Mar 09 15:35:13 c-cube wpa_supplicant[705]: nl80211: deinit ifname=wlp2s0 disabled_11b_rates=0
Mar 09 15:35:13 c-cube wpa_supplicant[705]: Could not read interface wlp2s0 flags: No such device
Mar 09 15:35:13 c-cube wpa_supplicant[705]: Could not read interface wlp2s0 flags: No such device
Mar 09 15:35:13 c-cube wpa_supplicant[705]: WEXT: Could not set interface 'wlp2s0' UP
Mar 09 15:35:13 c-cube wpa_supplicant[705]: wlp2s0: Failed to initialize driver interface
Mar 09 15:35:13 c-cube systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/n/a
Mar 09 15:35:13 c-cube systemd[1]: wpa_supplicant.service: Unit entered failed state.
Mar 09 15:35:13 c-cube systemd[1]: wpa_supplicant.service: Failed with result 'exit-code'.
Mar 09 15:35:49 c-cube systemd[1]: Stopped WPA Supplicant.
Mar 09 15:35:49 c-cube systemd[1]: Started WPA Supplicant.
Mar 09 15:35:49 c-cube wpa_supplicant[1658]: Successfully initialized wpa_supplicant
```

and my wlan device is indeed called wlp2s0.
