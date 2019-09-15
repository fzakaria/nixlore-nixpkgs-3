From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi and Bluetooth: hci0 firmware fails to load with kernel 5.2.14
Date: Sun, 15 Sep 2019 13:48:42 +0000
Message-ID: <68770.c531566962@nixpkgs.nixlore.dev>
In-Reply-To: <68770@nixpkgs.nixlore.dev>
References: <68770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68770#issuecomment-531566962
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the latest Arch LiveCD 2019.09 with slightly older kernel and both Wifi and Bluetooth works

Dmesg output

```sh
iwlwifi 0000:52:00.0: enabling device (0000 -> 0002)
iwlwifi 0000:52:00.0: Found debug destination: EXTERNAL_DRAM
iwlwifi 0000:52:00.0: Found debug configuration: 0
iwlwifi 0000:52:00.0: loaded firmware version 48.954cff6d.0 op_mode iwlmvm
iwlwifi 0000:52:00.0: Detected Intel(R) Wi-Fi 6 AX200 160MHz, REV=0x340
iwlwifi 0000:52:00.0: Applying debug destination EXTERNAL_DRAM
iwlwifi 0000:52:00.0: Allocated 0x00400000 bytes for firmware monitor.
iwlwifi 0000:52:00.0: base HW address: dc:71:96:f0:ed:ad
iwlwifi 0000:52:00.0 wlp82s0: renamed from wlan0
```

```sh
Bluetooth: Core ver 2.22
Bluetooth: HCI device and connection manager initialized
Bluetooth: HCI socket layer initialized
Bluetooth: L2CAP socket layer initialized
Bluetooth: SCO socket layer initialized
Bluetooth: hci0: Bootloader revision 0.3 build 0 week 24 2017
Bluetooth: hci0: Device revision is 1
Bluetooth: hci0: Secure boot is enabled
Bluetooth: hci0: OTP lock is enabled
Bluetooth: hci0: API lock is enabled
Bluetooth: hci0: Debug lock is disabled
Bluetooth: hci0: Minimum firmware build 1 week 10 2014
Bluetooth: hci0: Found device firmware: intel/ibt-20-1-3.sfi
Bluetooth: hci0: Waiting for firmware download to complete
Bluetooth: hci0: Firmware loaded in 1802869 usecs
Bluetooth: hci0: Waiting for device to boot
Bluetooth: hci0: Device booted in 12709 usecs
Bluetooth: hci0: Found Intel DDC parameters: intel/ibt-20-1-3.ddc
Bluetooth: hci0: Applying Intel DDC parameters completed
```
```sh
Linux archiso 5.2.11-arch1-1-ARCH #1 SMP PREEMPT Thu Aug 29 08:09:36 UTC 2019 x86_64 GNU/Linux
```

Seems NixOS Kernel does not contain latest Intel wifi drivers
