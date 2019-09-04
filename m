From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer ISO stuck in stage1 when booted from (micro) SD card
Date: Wed, 04 Sep 2019 09:38:43 +0000
Message-ID: <67821.c527825208@nixpkgs.nixlore.dev>
In-Reply-To: <67821@nixpkgs.nixlore.dev>
References: <67821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67821#issuecomment-527825208
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell it must be this PCIe device:
```
01:00.0 Unassigned class [ff00]: Realtek Semiconductor Co., Ltd. RTS525A PCI Express Card Reader (rev 01)
	Subsystem: Dell Device 08af
	Flags: bus master, fast devsel, latency 0, IRQ 131
	Memory at 9c400000 (32-bit, non-prefetchable) [size=4K]
	Capabilities: [80] Power Management version 3
	Capabilities: [90] MSI: Enable+ Count=1/1 Maskable- 64bit+
	Capabilities: [b0] Express Endpoint, MSI 00
	Capabilities: [100] Advanced Error Reporting
	Capabilities: [148] Device Serial Number 00-00-00-01-00-4c-e0-00
	Capabilities: [158] Latency Tolerance Reporting
	Capabilities: [160] L1 PM Substates
	Kernel driver in use: rtsx_pci
	Kernel modules: rtsx_pci
```

And these are the potential modules:

```
# lsmod | grep mmc
mmc_block              45056  0
rtsx_pci_sdmmc         32768  0
mmc_core              155648  2 rtsx_pci_sdmmc,mmc_block
rtsx_pci               69632  2 rtsx_pci_sdmmc,rtsx_pci_ms
```

(from a running 19.09 system)

I can still back to the installer on the SD card and get details some time in the next days.
