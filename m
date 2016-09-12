From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Mon, 12 Sep 2016 20:29:10 +0000
Message-ID: <18041.c246481184@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-246481184
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked the connection of the dock and moved the USB cable in and out at the dock.
> Suddently the screens are back!

I've tried two HDMI cables and displays and both USB ports. At this point I'd be surprised if I had a cabling issue.

> strace log shows that you do have `[libevdi] ioctl: drop_master error=-1` in the output. Maybe that's the problem?

I don't know, it doesn't mean anything to me.

> check that your USB device vendor id is `17e9`

```
> lsusb
Bus 002 Device 005: ID 17e9:436f DisplayLink
```

Looks right.

Kernel log when I plug the thing in:

```
Sep 12 16:26:20 renzo kernel: usb 2-2: new SuperSpeed USB device number 10 using xhci_hcd
Sep 12 16:26:20 renzo kernel: usb 2-2: New USB device found, idVendor=2109, idProduct=0210
Sep 12 16:26:20 renzo kernel: usb 2-2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Sep 12 16:26:20 renzo kernel: usb 2-2: Product: USB3.0 Hub             
Sep 12 16:26:20 renzo kernel: usb 2-2: Manufacturer: VIA Labs, Inc.         
Sep 12 16:26:20 renzo kernel: hub 2-2:1.0: USB hub found
Sep 12 16:26:20 renzo kernel: hub 2-2:1.0: 1 port detected
Sep 12 16:26:20 renzo kernel: usb 1-2: new high-speed USB device number 11 using xhci_hcd
Sep 12 16:26:20 renzo kernel: usb 1-2: New USB device found, idVendor=2109, idProduct=2210
Sep 12 16:26:20 renzo kernel: usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Sep 12 16:26:20 renzo kernel: usb 1-2: Product: USB2.0 Hub             
Sep 12 16:26:20 renzo kernel: usb 1-2: Manufacturer: VIA Labs, Inc.         
Sep 12 16:26:20 renzo kernel: hub 1-2:1.0: USB hub found
Sep 12 16:26:20 renzo kernel: hub 1-2:1.0: 4 ports detected
Sep 12 16:26:22 renzo kernel: usb 2-2.1: new SuperSpeed USB device number 11 using xhci_hcd
Sep 12 16:26:22 renzo kernel: usb 2-2.1: New USB device found, idVendor=17e9, idProduct=436f
Sep 12 16:26:22 renzo kernel: usb 2-2.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Sep 12 16:26:22 renzo kernel: usb 2-2.1: Product: Dell 4-in-1 Adapter
Sep 12 16:26:22 renzo kernel: usb 2-2.1: Manufacturer: DisplayLink
Sep 12 16:26:22 renzo kernel: usb 2-2.1: SerialNumber: 1507240231
Sep 12 16:26:22 renzo kernel: usb 2-2.1: Warning! Unlikely big volume range (=511), cval->res is probably wrong.
Sep 12 16:26:22 renzo kernel: usb 2-2.1: [14] FU [Dell USB Audio Playback Volume] ch = 6, val = -8176/0/16
Sep 12 16:26:22 renzo kernel: cdc_ncm 2-2.1:1.5: MAC-Address: 9c:eb:e8:24:a9:f6
Sep 12 16:26:22 renzo kernel: cdc_ncm 2-2.1:1.5: setting rx_max = 16384
Sep 12 16:26:22 renzo kernel: cdc_ncm 2-2.1:1.5: setting tx_max = 16384
Sep 12 16:26:22 renzo kernel: cdc_ncm 2-2.1:1.5 usb0: register 'cdc_ncm' at usb-0000:00:14.0-2.1, CDC NCM, 9c:eb:e8:24:a9:f6
Sep 12 16:26:22 renzo kernel: cdc_ncm 2-2.1:1.5 enp0s20f0u2u1i5: renamed from usb0
Sep 12 16:26:22 renzo kernel: IPv6: ADDRCONF(NETDEV_UP): enp0s20f0u2u1i5: link is not ready
Sep 12 16:26:22 renzo kernel: IPv6: ADDRCONF(NETDEV_UP): enp0s20f0u2u1i5: link is not ready
Sep 12 16:26:22 renzo kernel: evdi: [D] evdi_painter_connect:433 (dev=-1) Connected with           (null)
Sep 12 16:26:22 renzo kernel: evdi: [D] evdi_detect:69 (dev=1) Painter is connected
Sep 12 16:26:22 renzo kernel: evdi: [D] evdi_detect:69 (dev=1) Painter is connected
Sep 12 16:26:22 renzo kernel: evdi: [D] evdi_painter_get_edid_copy:186 (dev=1) 00 ff ff
Sep 12 16:26:25 renzo kernel: cdc_ncm 2-2.1:1.5 enp0s20f0u2u1i5: network connection: disconnected
```
