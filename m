From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: no such interface 'org.freedesktop.DBus.Properties'
Date: Mon, 03 Jul 2017 08:21:36 +0000
Message-ID: <27080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27080
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a `nixos-rebuild switch` to 1add3519dffca4fa40e539904c3c9522582167f7 I noticed the following after a reboot when trying to connect to a WiFi network via KDE/Plasma.
```
Jul 03 09:06:42 fr-laptop kernel: iwlwifi 0000:02:00.0: Radio type=0x2-0x1-0x0
Jul 03 09:06:42 fr-laptop kernel: iwlwifi 0000:02:00.0: L1 Enabled - LTR Disabled
Jul 03 09:06:42 fr-laptop kernel: iwlwifi 0000:02:00.0: L1 Enabled - LTR Disabled
Jul 03 09:06:42 fr-laptop kernel: iwlwifi 0000:02:00.0: Radio type=0x2-0x1-0x0
Jul 03 09:06:42 fr-laptop kernel: iwlwifi 0000:02:00.0: L1 Enabled - LTR Disabled
Jul 03 09:06:42 fr-laptop xsession[1236]: "No such interface 'org.freedesktop.DBus.Properties' on object at path /org/freedesktop/NetworkManager/ActiveConnection/4"
Jul 03 09:06:42 fr-laptop kernel: iwlwifi 0000:02:00.0: L1 Enabled - LTR Disabled
Jul 03 09:06:42 fr-laptop xsession[1236]: Connection broken with state 4 and error: "Unknown error"
Jul 03 09:06:42 fr-laptop xsession[1236]: "No such interface 'org.freedesktop.DBus.Properties' on object at path /org/freedesktop/NetworkManager/ActiveConnection/4"
Jul 03 09:06:42 fr-laptop xsession[1236]: "No such interface 'org.freedesktop.DBus.Properties' on object at path /org/freedesktop/NetworkManager/ActiveConnection/4"
Jul 03 09:06:42 fr-laptop kernel: IPv6: ADDRCONF(NETDEV_UP): wlp2s0: link is not ready
Jul 03 09:06:42 fr-laptop NetworkManager[938]: <warn>  [1499065602.0030] device (wlp2s0): Activation: failed for connection 'eduroam'
Jul 03 09:06:42 fr-laptop wpa_supplicant[1141]: wlp2s0: CTRL-EVENT-DISCONNECTED bssid=00:78:88:99:3a:00 reason=3 locally_generated=1
Jul 03 09:06:42 fr-laptop kernel: wlp2s0: aborting authentication with 00:78:88:99:3a:00 by local choice (Reason: 3=DEAUTH_LEAVING)
Jul 03 09:06:42 fr-laptop NetworkManager[938]: <warn>  [1499065602.0013] device (wlp2s0): Activation: (wifi) association took too long, failing activation
Jul 03 09:06:41 fr-laptop kernel: wlp2s0: send auth to 00:78:88:99:3a:00 (try 2/3)
Jul 03 09:06:40 fr-laptop kernel: wlp2s0: send auth to 00:78:88:99:3a:00 (try 1/3)
Jul 03 09:06:40 fr-laptop kernel: wlp2s0: authenticate with 00:78:88:99:3a:00
Jul 03 09:06:40 fr-laptop wpa_supplicant[1141]: wlp2s0: SME: Trying to authenticate with 00:78:88:99:3a:00 (SSID='eduroam' freq=2412 MHz)
```
## Technical details

NixOS at 1add3519dffca4fa40e539904c3c9522582167f7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27080
