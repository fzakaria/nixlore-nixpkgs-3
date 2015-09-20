From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 19:11:51 +0000
Message-ID: <9948.c141821824@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141821824
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm...

So, the only real difference I see is that where you have this:

```
boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" "usb_storage" "wl" ];
boot.kernelModules = [ "kvm-intel" ];
```

I have:

```
boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "usbhid" "usb_storage" ];
boot.kernelModules = [ "kvm-intel" "wl" ];
```

I suppose it's pretty unlikely, but I perhaps `wl` and/or `cfg80211` kernel modules might not be loaded? If you run `lsmod`, you should see some entries like the following:

```
wl                   6294258  0
cfg80211              440586  1 wl
```

Meanwhile, I'll try making my config look more like yours and see if I can break my wifi. Thanks for being patient :).
