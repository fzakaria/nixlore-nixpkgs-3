From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Sat, 07 May 2016 22:40:02 +0000
Message-ID: <15174.c217673341@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-217673341
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is related, but it appears that auto mounting my phone has stopped working too.

I have this in my config:

```
  services = {
    ntp.enable = true;
    locate.enable = true;
    dbus.enable = true;
    udisks2.enable = true;
    udev.packages = [ pkgs.libmtp ];
  };
```

Previously I could open thunar, plug in my android via USB, enable file transfer, and then copy files with thunar. Now I don't see my phone in thunar. Dmesg says:

```
[389866.730850] usb 3-6: new high-speed USB device number 12 using xhci_hcd
[389866.896147] usb 3-6: New USB device found, idVendor=18d1, idProduct=4ee1
[389866.896151] usb 3-6: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[389866.896152] usb 3-6: Product: Nexus 6
[389866.896154] usb 3-6: Manufacturer: motorola
[389866.896155] usb 3-6: SerialNumber: ZX1G22RRXP
```
