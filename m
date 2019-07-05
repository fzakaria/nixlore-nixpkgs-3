From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Valve Index not detected
Date: Fri, 05 Jul 2019 20:08:40 +0000
Message-ID: <64352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64352
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I connected my Valve Index while having Steam and SteamVR started, but it was not detected.

Steam log when connecting the HMD:

```
sh: lsusb: command not found
sh: lsusb: command not found
sh: lsusb: command not found
Local Device Found
  type: 045e 001b
  path: sdl://0
  serial_number:  - 0
  Manufacturer: 
  Product:      Microsoft SideWinder Force Feedback 2 Joystick
  Release:      100
  Interface:    -1
```

I will try to fix it by adding `lsusb` to Steam package.

syslog:
```

Jul 04 22:52:02 gaming kernel: usb 3-1.3: new high-speed USB device number 28 using xhci_hcd
Jul 04 22:52:02 gaming kernel: usb 3-1.3: New USB device found, idVendor=28de, idProduct=2613, bcdDevice= 1.82
Jul 04 22:52:02 gaming kernel: usb 3-1.3: New USB device strings: Mfr=0, Product=0, SerialNumber=0
Jul 04 22:52:02 gaming kernel: hub 3-1.3:1.0: USB hub found
Jul 04 22:52:02 gaming kernel: hub 3-1.3:1.0: 3 ports detected
Jul 04 22:52:05 gaming kernel: usb 3-1.3.3: new high-speed USB device number 29 using xhci_hcd
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3: New USB device found, idVendor=0424, idProduct=2744, bcdDevice= 2.21
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3: Product: USB2744
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3: Manufacturer: Microchip Tech
Jul 04 22:52:06 gaming kernel: hub 3-1.3.3:1.0: USB hub found
Jul 04 22:52:06 gaming kernel: hub 3-1.3.3:1.0: 5 ports detected
Jul 04 22:52:06 gaming kernel: usb 4-3: new SuperSpeed Gen 1 USB device number 32 using xhci_hcd
Jul 04 22:52:06 gaming kernel: usb 4-3: New USB device found, idVendor=0424, idProduct=5744, bcdDevice= 2.21
Jul 04 22:52:06 gaming kernel: usb 4-3: New USB device strings: Mfr=2, Product=3, SerialNumber=0
Jul 04 22:52:06 gaming kernel: usb 4-3: Product: USB5744
Jul 04 22:52:06 gaming kernel: usb 4-3: Manufacturer: Microchip Tech
Jul 04 22:52:06 gaming kernel: hub 4-3:1.0: USB hub found
Jul 04 22:52:06 gaming kernel: hub 4-3:1.0: 4 ports detected
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.1: new full-speed USB device number 30 using xhci_hcd
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.1: New USB device found, idVendor=28de, idProduct=2300, bcdDevice= 2.00
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.1: Product: Index HMD
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.1: Manufacturer: Valve
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.1: SerialNumber: LHR-89917901
Jul 04 22:52:06 gaming kernel: hid-generic 0003:28DE:2300.0022: hiddev99,hidraw5: USB HID v1.11 Device [Valve Index HMD] on usb-0000:23:00.0-1.3.3.1/input0
Jul 04 22:52:06 gaming kernel: hid-generic 0003:28DE:2300.0023: hiddev100,hidraw6: USB HID v1.11 Device [Valve Index HMD] on usb-0000:23:00.0-1.3.3.1/input1
Jul 04 22:52:06 gaming kernel: hid-generic 0003:28DE:2300.0024: hiddev101,hidraw7: USB HID v1.11 Device [Valve Index HMD] on usb-0000:23:00.0-1.3.3.1/input2
Jul 04 22:52:06 gaming mtp-probe[8225]: checking bus 3, device 30: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.1"
Jul 04 22:52:06 gaming mtp-probe[8225]: bus: 3, device: 30 was not an MTP device
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.5: new high-speed USB device number 31 using xhci_hcd
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.5: New USB device found, idVendor=0424, idProduct=2740, bcdDevice= 2.00
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.5: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.5: Product: Hub Controller
Jul 04 22:52:06 gaming kernel: usb 3-1.3.3.5: Manufacturer: Microchip Tech
Jul 04 22:52:06 gaming mtp-probe[8230]: checking bus 3, device 31: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.5"
Jul 04 22:52:06 gaming mtp-probe[8230]: bus: 3, device: 31 was not an MTP device
Jul 04 22:52:06 gaming mtp-probe[8234]: checking bus 3, device 31: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.5"
Jul 04 22:52:06 gaming mtp-probe[8234]: bus: 3, device: 31 was not an MTP device
Jul 04 22:52:06 gaming mtp-probe[8235]: checking bus 3, device 30: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.1"
Jul 04 22:52:06 gaming mtp-probe[8235]: bus: 3, device: 30 was not an MTP device
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.2: new full-speed USB device number 32 using xhci_hcd
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.2: New USB device found, idVendor=28de, idProduct=2102, bcdDevice= 1.00
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.2: Product: Valve VR Radio
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.2: Manufacturer: Valve Corporation
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.2: SerialNumber: C27DFDD863-RYB
Jul 04 22:52:07 gaming kernel: hid-generic 0003:28DE:2102.0025: hiddev102,hidraw8: USB HID v1.11 Device [Valve Corporation Valve VR Radio] on usb-0000:23:00.0-1.3.3.2/input0
Jul 04 22:52:07 gaming kernel: cdc_acm 3-1.3.3.2:1.1: ttyACM0: USB ACM device
Jul 04 22:52:07 gaming mtp-probe[8245]: checking bus 3, device 32: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.2"
Jul 04 22:52:07 gaming mtp-probe[8245]: bus: 3, device: 32 was not an MTP device
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.3: new full-speed USB device number 33 using xhci_hcd
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.3: New USB device found, idVendor=28de, idProduct=2102, bcdDevice= 1.00
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.3: Product: Valve VR Radio & HMD Mic
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.3: Manufacturer: Valve Corporation
Jul 04 22:52:07 gaming kernel: usb 3-1.3.3.3: SerialNumber: 8E42C2C784-LYM
Jul 04 22:52:07 gaming kernel: hid-generic 0003:28DE:2102.0026: hiddev103,hidraw9: USB HID v1.11 Device [Valve Corporation Valve VR Radio & HMD Mic] on usb-0000:23:00.0-1.3.3.3/input0
Jul 04 22:52:07 gaming mtp-probe[8250]: checking bus 3, device 33: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.3"
Jul 04 22:52:07 gaming mtp-probe[8250]: bus: 3, device: 33 was not an MTP device
Jul 04 22:52:07 gaming mtp-probe[8255]: checking bus 3, device 32: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.2"
Jul 04 22:52:07 gaming mtp-probe[8255]: bus: 3, device: 32 was not an MTP device
Jul 04 22:52:07 gaming systemd-udevd[8253]: Process '/nix/store/85y79rb3hcm878jfyv6wf67p2vicj3j8-alsa-utils-1.1.8/sbin/alsactl restore 2' failed with exit code 99.
Jul 04 22:52:07 gaming mtp-probe[8258]: checking bus 3, device 33: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb3/3-1/3-1.3/3-1.3.3/3-1.3.3.3"
Jul 04 22:52:07 gaming mtp-probe[8258]: bus: 3, device: 33 was not an MTP device
Jul 04 22:52:07 gaming rtkit-daemon[1896]: Supervising 3 threads of 1 processes of 1 users.
Jul 04 22:52:07 gaming rtkit-daemon[1896]: Successfully made thread 8261 of process 1894 (/nix/store/jkbs2xf673axs4gdayl8zpycb6n515rx-pulseaudio-12.2/bin/pulseaudio) owned by 'davidak' RT at priority 5.
Jul 04 22:52:07 gaming rtkit-daemon[1896]: Supervising 4 threads of 1 processes of 1 users.
Jul 04 22:52:08 gaming kernel: usb 4-3.1: new SuperSpeed Gen 1 USB device number 33 using xhci_hcd
Jul 04 22:52:08 gaming kernel: usb 4-3.1: New USB device found, idVendor=28de, idProduct=2400, bcdDevice= 0.04
Jul 04 22:52:08 gaming kernel: usb 4-3.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 04 22:52:08 gaming kernel: usb 4-3.1: Product: 3D Camera
Jul 04 22:52:08 gaming kernel: usb 4-3.1: Manufacturer: Etron Technology, Inc.
Jul 04 22:52:08 gaming kernel: usb 4-3.1: SerialNumber: 00000001
Jul 04 22:52:08 gaming kernel: uvcvideo: Found UVC 1.00 device 3D Camera (28de:2400)
Jul 04 22:52:09 gaming kernel: uvcvideo 4-3.1:1.0: Entity type for entity Extension 4 was not initialized!
Jul 04 22:52:09 gaming kernel: uvcvideo 4-3.1:1.0: Entity type for entity Processing 3 was not initialized!
Jul 04 22:52:09 gaming kernel: uvcvideo 4-3.1:1.0: Entity type for entity Camera 1 was not initialized!
Jul 04 22:52:09 gaming kernel: input: 3D Camera: eTronVideo as /devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb4/4-3/4-3.1/4-3.1:1.0/input/input29
Jul 04 22:52:09 gaming mtp-probe[8270]: checking bus 4, device 33: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb4/4-3/4-3.1"
Jul 04 22:52:09 gaming mtp-probe[8270]: bus: 4, device: 33 was not an MTP device
Jul 04 22:52:09 gaming mtp-probe[8281]: checking bus 4, device 33: "/sys/devices/pci0000:20/0000:20:09.0/0000:23:00.0/usb4/4-3/4-3.1"
Jul 04 22:52:09 gaming mtp-probe[8281]: bus: 4, device: 33 was not an MTP device
```

### Steps to reproduce

1. open Steam and Steam VR
1. connect your Valve Index HMD ;)
1. SteamVR should display the headset, controllers and base stations

It works on Windows 10.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173028.7152cb297ad (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173028.7152cb297ad, nixos-hardware, nixos-unstable-19.09pre184359.73392e79aa6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64352
