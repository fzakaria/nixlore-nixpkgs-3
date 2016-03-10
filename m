From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant starts before wlan interface is ready
Date: Thu, 10 Mar 2016 01:45:44 +0000
Message-ID: <13136.c194613223@nixpkgs.nixlore.dev>
In-Reply-To: <13136@nixpkgs.nixlore.dev>
References: <13136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13136#issuecomment-194613223
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs Can you look through your `journalctl` ? I just had something odd happening, where `wpa_supplicant` seemed unaware of the interface rename:

```
Mar 10 01:31:37 nixus wpa_supplicant[644]: Could not read interface wlan0 flags: No such device
Mar 10 01:31:37 nixus wpa_supplicant[644]: nl80211: Driver does not support authentication/association or connect commands
Mar 10 01:31:37 nixus wpa_supplicant[644]: nl80211: deinit ifname=wlan0 disabled_11b_rates=0
Mar 10 01:31:37 nixus wpa_supplicant[644]: Could not read interface wlan0 flags: No such device
Mar 10 01:31:37 nixus wpa_supplicant[644]: Could not read interface wlan0 flags: No such device
Mar 10 01:31:37 nixus wpa_supplicant[644]: WEXT: Could not set interface 'wlan0' UP
Mar 10 01:31:37 nixus wpa_supplicant[644]: wlan0: Failed to initialize driver interface
```

I wonder if this is what happened to you.
