From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating a wifi hotspot doesn't work
Date: Fri, 06 Sep 2019 11:59:55 +0000
Message-ID: <67956.c528826466@nixpkgs.nixlore.dev>
In-Reply-To: <67956@nixpkgs.nixlore.dev>
References: <67956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67956#issuecomment-528826466
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have managed to get the log:
If you compare it with the one in https://bugzilla.redhat.com/show_bug.cgi?id=1518190 it is nearly identical. Also search results for the various in-between errors pointed me again to fedora forums where the issue was closed after an update.
In particular this bug report: https://bugzilla.redhat.com/show_bug.cgi?id=1463245 emphasizes that the warning `nl80211 driver interface is not designed to be used with ap_scan=2; this can result in connection failures` is not the issue.
Here are the relevant parts of the log:
```
Sep 06 13:49:37 Ondolinde nm-dispatcher[11238]: req:1 'down' [wlo1]: new request (1 scripts)
Sep 06 13:49:37 Ondolinde nm-dispatcher[11238]: req:1 'down' [wlo1]: start running ordered scripts...
Sep 06 13:49:37 Ondolinde wpa_supplicant[859]: wlo1: CTRL-EVENT-SCAN-FAILED ret=-100
Sep 06 13:49:37 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:49:37 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:49:37 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:49:37 Ondolinde wpa_supplicant[859]: Note: nl80211 driver interface is not designed to be used with ap_scan=2; this can result in connection failures
Sep 06 13:49:37 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:49:38 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:49:38 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: Using interface wlo1 with hwaddr 84:3a:4b:58:5c:24 and ssid "Ondolinde"
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: Interface initialization failed
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: wlo1: interface state UNINITIALIZED->DISABLED
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: wlo1: AP-DISABLED
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: wlo1: Unable to setup interface.
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: Failed to initialize AP interface
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: wlo1: interface state DISABLED->DISABLED
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: wlo1: AP-DISABLED
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: hostapd_free_hapd_data: Interface wlo1 wasn't started
Sep 06 13:49:38 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:49:38 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:49:38 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:49:38 Ondolinde wpa_supplicant[859]: wlo1: CTRL-EVENT-DISCONNECTED bssid=84:3a:4b:58:5c:24 reason=3 locally_generated=1
Sep 06 13:50:02 Ondolinde NetworkManager[760]: <warn>  [1567770602.8102] device (wlo1): Activation: (wifi) Hotspot network creation took too long, failing activation
Sep 06 13:50:02 Ondolinde NetworkManager[760]: <warn>  [1567770602.8126] device (wlo1): Activation: failed for connection 'wifi-hotspot'
Sep 06 13:50:02 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:50:02 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:03 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:03 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:50:03 Ondolinde wpa_supplicant[859]: wlo1: Reject scan trigger since one is already pending
Sep 06 13:50:06 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:06 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:06 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:50:06 Ondolinde wpa_supplicant[859]: Note: nl80211 driver interface is not designed to be used with ap_scan=2; this can result in connection failures
Sep 06 13:50:06 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:07 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:07 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: Using interface wlo1 with hwaddr 84:3a:4b:58:5c:24 and ssid "Ondolinde"
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: Interface initialization failed
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: wlo1: interface state UNINITIALIZED->DISABLED
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: wlo1: AP-DISABLED
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: wlo1: Unable to setup interface.
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: Failed to initialize AP interface
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: wlo1: interface state DISABLED->DISABLED
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: wlo1: AP-DISABLED
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: hostapd_free_hapd_data: Interface wlo1 wasn't started
Sep 06 13:50:07 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:07 Ondolinde kernel: iwlwifi 0000:24:00.0: Radio type=0x1-0x2-0x0
Sep 06 13:50:07 Ondolinde kernel: IPv6: ADDRCONF(NETDEV_UP): wlo1: link is not ready
Sep 06 13:50:07 Ondolinde wpa_supplicant[859]: wlo1: CTRL-EVENT-DISCONNECTED bssid=84:3a:4b:58:5c:24 reason=3 locally_generated=1
```
