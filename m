From: "erobl" <erobl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 07 Feb 2019 22:44:56 +0000
Message-ID: <22014.c461623906@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-461623906
X-GitHub-Login: erobl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wifi also doesn't work, which is a big problem since the device only has wifi in terms of network connection. I'm not sure if `network.wireless.enable` does anything other than starting wpa_supplicant on boot, but any command related to using the wlan0 interface fails, for example:

```
$ iwlist wlan0 scan
[time] brcmfmac: brcmf_run_escan: error (-4)
[time] brcmfmac: brcmf_cfg80211_scan: scan error (-4)
wlan0 Interface doesn't support scanning : Interrupted system call
```

It might have something to do with [this incantation](https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi#Raspberry_Pi_3B.2B) but I can't install it because I have no network connection.
