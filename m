From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:03:40 +0000
Message-ID: <9948.c141828676@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141828676
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I removed `'wl"` from the `hardware-configuration.nix`, replaced it with `brcmfmac` and put the `enableAllFirmware` flag there. Still no luck.

here is what `lspci -v` reports:
```
04:00.0 Network controller: Broadcom Corporation BCM43602 802.11ac Wireless LAN SoC (rev 01)
    Subsystem: Apple Inc. Device 0152
    Flags: bus master, fast devsel, latency 0
    Memory at b0800000 (64-bit, non-prefetchable) [size=32K]
    Memory at b0400000 (64-bit, non-prefetchable) [size=4M]
    Capabilities: [48] Power Management version 3
    Capabilities: [58] MSI: Enable- Count=1/16 Maskable- 64bit+
    Capabilities: [68] Vendor Specific Information: Len=44 <?>
    Capabilities: [ac] Express Endpoint, MSI 00
    Capabilities: [100] Advanced Error Reporting
    Capabilities: [13c] Device Serial Number 47-91-32-ff-ff-7d-ac-bc
    Capabilities: [150] Power Budgeting <?>
    Capabilities: [160] Virtual Channel
    Capabilities: [1b0] Latency Tolerance Reporting
    Capabilities: [220] #15
    Capabilities: [240] L1 PM Substates
```
Also, `sudo lshw -C network` returns (I've removed the ethernet noise):
```
  *-network UNCLAIMED
       physical id: 0
       bus info: pci@0000:04:00.0
       version: 01
       width: 64 bits
       clock: 33MHz
       capabilities: pm msi pciexpress bus_master cap_list
       configuration: latency=0
       resources: memory:b0800000-b0807fff memory:b0400000-b07fffff
```
Lastly, `lsmod | grep brcmfmac` returns:
```
[aaronlevin@aaronlevin-nixos:~]$ lsmod | grep brcmfmac
brcmfmac              171296  0
brcmutil                5753  1 brcmfmac
mmc_core               94507  1 brcmfmac
cfg80211              440586  1 brcmfmac
```
