From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amdgpu driver with newest kernel has no display at all
Date: Sat, 28 Jul 2018 18:08:34 +0000
Message-ID: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
No display even though no obvious error is presented.
Journalctl (full): 
https://gist.github.com/Mounium/715146ce2ce1993ade521d11b25766fd

Priority >= 4 logs: 
```
[Firmware Bug]: TSC_DEADLINE disabled due to Errata; please update microcode to version: 0x22 (or later)
ENERGY_PERF_BIAS: Set to 'normal', was 'performance'
ENERGY_PERF_BIAS: View and update with x86_energy_perf_policy(8)
pmd_set_huge: Cannot satisfy [mem 0xf8000000-0xf8200000] with a huge-page mapping due to MTRR override.
usb 3-8: device descriptor read/64, error -71
booting system configuration /nix/store/gx1bd0k70xzsp8js4sxrv6mlskg3kh73-nixos-system-eni-18.09.git.e7d5785
Failed to find module 'snd_pcm_oss'
Specified group 'render' unknown
Specified group 'kvm' unknown
r8169 0000:03:00.0: can't disable ASPM; OS doesn't have ASPM control
FAT-fs (sda1): Volume was not properly unmounted. Some data may be corrupt. Please run fsck.
CRAT table not found
resource sanity check: requesting [mem 0x000c0000-0x000dffff], which spans more than PCI Bus 0000:00 [mem 0x000d0000-0x000d3fff window]
caller pci_map_rom+0x58/0xe0 mapping multiple BARs
Process '/nix/store/jhqbxszrw2dfgl6m0ilbf4fp7cq6jrjx-alsa-utils-1.1.6/sbin/alsactl restore 0' failed with exit code 99.
Process '/nix/store/jhqbxszrw2dfgl6m0ilbf4fp7cq6jrjx-alsa-utils-1.1.6/sbin/alsactl restore 1' failed with exit code 99.
platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
```


### Steps to reproduce
Nixos-rebuilding at e7d5785 commit, with amdgpu driver and linuxPackages_latest as kernel (4.17.10). 


## Technical details
AMD R9 380 as card

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44183
