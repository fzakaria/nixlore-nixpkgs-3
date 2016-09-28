From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Wed, 28 Sep 2016 07:33:11 +0000
Message-ID: <19029.c250093366@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250093366
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upon resume it gets a disconnect/deinit of the interface and stops, then doesn't start back up when the interface is back up.

> Sep 27 21:48:36 shlevy-laptop wpa_supplicant[813]: wlp3s0: WPA: Group rekeying completed with 6
> Sep 28 03:02:02 shlevy-laptop wpa_supplicant[813]: wlp3s0: CTRL-EVENT-DISCONNECTED bssid=60:33:
> Sep 28 03:02:02 shlevy-laptop wpa_supplicant[813]: nl80211: deinit ifname=p2p-dev-wlp3s0 disabl
> Sep 28 03:02:02 shlevy-laptop systemd[1]: Stopping Supplicant wlp3s0...
> Sep 28 03:02:02 shlevy-laptop wpa_supplicant[813]: p2p-dev-wlp3s0: CTRL-EVENT-TERMINATING
> Sep 28 03:02:02 shlevy-laptop wpa_supplicant[813]: nl80211: deinit ifname=wlp3s0 disabled_11b_r
> Sep 28 03:02:02 shlevy-laptop systemd[1]: Stopped Supplicant wlp3s0.
