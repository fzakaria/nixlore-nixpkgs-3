From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_4_18 mouse pointer does not move when using USB mouse
Date: Fri, 17 Aug 2018 00:23:04 +0000
Message-ID: <45165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45165
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After rebuilding my system with on the latest master, my USB mouse stopped moving, although the buttons and the scrolling remained functional. The mouse moves if I use the touchpad.

I tracked it to the commit https://github.com/NixOS/nixpkgs/commit/92369900575c581ce9e9d70f23d39cf08943ad2f which updated the kernel to 4.18.

### Steps to reproduce

Setup your nixpkgs at 92369900575c581ce9e9d70f23d39cf08943ad2f and run `nixos-rebuild boot`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.1, NixOS, 18.09.git.ed2148b5af8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(kalbasit): `"nixos-18.09pre145679.dae9cf6106d"`
 - nixpkgs: `/code/personal/base/src/github.com/kalbasit/system/external/nixpkgs`

UDEV info about the device in question

```
$ udevadm info -q all -p /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.2/1-2.2:1.0/0003:214E:0004.000A/input/input34
P: /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.2/1-2.2:1.0/0003:214E:0004.000A/input/input34
E: DEVPATH=/devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.2/1-2.2:1.0/0003:214E:0004.000A/input/input34
E: EV=100013
E: ID_BUS=usb
E: ID_FOR_SEAT=input-pci-0000_00_14_0-usb-0_2_2_1_0
E: ID_INPUT=1
E: ID_INPUT_KEY=1
E: ID_INPUT_KEYBOARD=1
E: ID_MODEL=GesturePoint_Mouse_Dongle
E: ID_MODEL_ENC=GesturePoint\x20Mouse\x20Dongle
E: ID_MODEL_ID=0004
E: ID_PATH=pci-0000:00:14.0-usb-0:2.2:1.0
E: ID_PATH_TAG=pci-0000_00_14_0-usb-0_2_2_1_0
E: ID_REVISION=0104
E: ID_SERIAL=Swiftpoint_Limited_GesturePoint_Mouse_Dongle_89FAB92832
E: ID_SERIAL_SHORT=89FAB92832
E: ID_TYPE=hid
E: ID_USB_DRIVER=usbhid
E: ID_USB_INTERFACES=:030101:030102:030000:
E: ID_USB_INTERFACE_NUM=00
E: ID_VENDOR=Swiftpoint_Limited
E: ID_VENDOR_ENC=Swiftpoint\x20Limited
E: ID_VENDOR_ID=214e
E: KEY=e080ffdf01cfffff fffffffffffffffe
E: MODALIAS=input:b0003v214Ep0004e0111-e0,1,4,14,k77,7D,7E,7F,ram4,lsfw
E: MSC=10
E: NAME="Swiftpoint Limited GesturePoint Mouse Dongle"
E: PATH=/nix/store/9gb7dkrkh83q5ibnb782ikbf8q53ydyb-udev-path/bin:/nix/store/9gb7dkrkh83q5ibnb782ikbf8q53ydyb-udev-path/sbin
E: PHYS="usb-0000:00:14.0-2.2/input0"
E: PRODUCT=3/214e/4/111
E: PROP=0
E: SUBSYSTEM=input
E: TAGS=:seat:
E: UNIQ="89FAB92832"
E: USEC_INITIALIZED=162757877
```

cc @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45165
