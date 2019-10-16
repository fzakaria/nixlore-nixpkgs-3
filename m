From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Wed, 16 Oct 2019 12:52:06 +0000
Message-ID: <71207.c542684731@nixpkgs.nixlore.dev>
In-Reply-To: <71207@nixpkgs.nixlore.dev>
References: <71207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71207#issuecomment-542684731
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to reboot after switching, because the interaction with nm-applet was somewhat broken. All WPA entries in nm-applet were greyed out. I was asked to reenter the password for a WLAN network but couldn't:

![2019-10-16-143140_721x200_scrot](https://user-images.githubusercontent.com/131599/66920572-d8015b80-f023-11e9-92ee-dfa582fd0a68.png)

After reboot WPA networks were available again. I had to reenter passwords, connections are working. WPA2/WPA3 (WPA-PSK SAE) mixed works, WPA3 (SAE) alone does not even though nm-applet offers to connect to it. NetworkManager receives a `GDBus.Error:net.connman.iwd.NotSupported` error.

Another bummer: My WLAN interface is not using predictive interface naming anymore (wlp2s0 before, now wlan0).

I don't have an EAP network in range now, so I can't test that until later tonight.

Switched back to `wifi.backend = "wpa_supplicant";` and after a switch iwd has vanished but wpa_supplicant does not get started. After another reboot WLAN works again and WPA3 networks are greyed out in nm-applet. And the WLAN interface is wlp2s0 again, so the renaming is caused by iwd apparently.

Tested on 8bf142e0 + dcc4078492574089a92fef38db8cda527b375e0f
