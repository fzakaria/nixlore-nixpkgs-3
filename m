From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WiFi broken in current nixos-unstable
Date: Fri, 31 Mar 2017 07:33:17 +0000
Message-ID: <24500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24500
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating my system to 8a919af, the WiFi interface is broken, i.e. I connect to any network. wpa_supplicant shows the following errors:

~~~
Successfully initialized wpa_supplicant
wlp2s0: SME: Trying to authenticate with c8:0e:14:2a:14:cc (SSID='My Secret ESSID' freq=5180 MHz)
wlp2s0: Trying to associate with c8:0e:14:2a:14:cc (SSID='My Secret ESSID' freq=5180 MHz)
wlp2s0: Associated with c8:0e:14:2a:14:cc
wlp2s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
wlp2s0: WPA: Key negotiation completed with c8:0e:14:2a:14:cc [PTK=CCMP GTK=CCMP]
wlp2s0: CTRL-EVENT-CONNECTED - Connection to c8:0e:14:2a:14:cc completed [id=0 id_str=]
wlp2s0: CTRL-EVENT-DISCONNECTED bssid=c8:0e:14:2a:14:cc reason=4 locally_generated=1
wlp2s0: SME: Trying to authenticate with c8:0e:14:2a:14:cc (SSID='My Secret ESSID' freq=5180 MHz)
wlp2s0: SME: Trying to authenticate with c8:0e:14:2a:14:cc (SSID='My Secret ESSID' freq=5180 MHz)
wlp2s0: SME: Trying to authenticate with c8:0e:14:2a:14:cc (SSID='My Secret ESSID' freq=5180 MHz)
wlp2s0: CTRL-EVENT-SSID-TEMP-DISABLED id=0 ssid="My Secret ESSID" auth_failures=1 duration=10 reason=CONN_FAILED
~~~

Reverting back to the previous channel state at 65593e6 fixed the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24500
