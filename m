From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 24 Sep 2020 16:44:28 +0000
Message-ID: <63720.c698460197@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-698460197
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone managed to get Bluetooth running? I added `hardware.bluetooth.enable = true;` in `configuration.nix`, but the kernel won't even discover the bluetooth device. Am I doing something wrong?

EDIT: OK, my kernel now *can* see the bluetooth controller:

~~~
[    7.392688] Bluetooth: Core ver 2.22
[    7.392781] NET: Registered protocol family 31
[    7.392784] Bluetooth: HCI device and connection manager initialized
[    7.396387] Bluetooth: HCI socket layer initialized
[    7.396400] Bluetooth: L2CAP socket layer initialized
[    7.396437] Bluetooth: SCO socket layer initialized
[    7.402700] brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43455-sdio for chip BCM4345/6
[    7.404570] Bluetooth: Generic Bluetooth SDIO driver ver 0.1
[    9.378818] 8021q: 802.1Q VLAN Support v1.8
[    9.420734] brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM4345/6 wl0: Feb 27 2018 03:15:32 version 7.45.154 (r684107 CY) FWID 01-4fbe0b04
[   10.798671] brcmfmac: brcmf_cfg80211_set_power_mgmt: power save enabled
[   11.170426] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   11.170431] Bluetooth: BNEP filters: protocol multicast
[   11.170441] Bluetooth: BNEP socket layer initialized
~~~

However, I still cannot enable it or use it:

~~~
# bluetoothctl
Agent registered
[bluetooth]# show
No default controller available
[bluetooth]# power on
No default controller available
~~~
