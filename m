From: "SupraSummus" <SupraSummus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network bridge setup fails on boot
Date: Mon, 09 Oct 2017 15:34:48 +0000
Message-ID: <30225.c335194587@nixpkgs.nixlore.dev>
In-Reply-To: <30225@nixpkgs.nixlore.dev>
References: <30225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30225#issuecomment-335194587
X-GitHub-Login: SupraSummus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the problem by removing wireless interface from bridge in system configuration and instructing hostapd to use a bridge:

```
  # bridge eth with lan
  # wifi will be added to bridge by hostapd
  networking.bridges.lan.interfaces = ["enp4s0"];

  # wifi access point
  services.hostapd = {
    enable = true;
    interface = "wlp2s0";
    ssid = "test";
    wpaPassphrase = "12345678";
    extraConfig = ''
      bridge=lan
    '';
  };
```

Quote from [default hostapd.conf](https://w1.fi/cgit/hostap/plain/hostapd/hostapd.conf):
```
# In case of atheros and nl80211 driver interfaces, an additional
# configuration parameter, bridge, may be used to notify hostapd if the
# interface is included in a bridge. This parameter is not used with Host AP
# driver. If the bridge parameter is not set, the drivers will automatically
# figure out the bridge interface (assuming sysfs is enabled and mounted to
# /sys) and this parameter may not be needed.
#
# For nl80211, this parameter can be used to request the AP interface to be
# added to the bridge automatically (brctl may refuse to do this before hostapd
# has been started to change the interface mode). If needed, the bridge
# interface is also created.
#bridge=br0
```

To conclude, this issue may be not an error in nixpkgs but rather effect of misconfiguration.
