From: "colehaus" <colehaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broadcom STA driver scan always returns 0 wireless networks
Date: Thu, 19 Apr 2018 13:18:17 +0000
Message-ID: <39151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39151
X-GitHub-Login: colehaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My BCM4359 wireless card worked fine on NixOS 17.09. When I upgraded to NixOS 18.03, it stopped working. In particular, the way it failed to work is that despite the device appearing healthy, no rfkill blocks etc, scans (via `wicd`, `iw` and `iwlist`) always returned zero wireless networks. 

More interesting is that reverting to the previous working configuration by selecting an old entry in the GRUB boot menu did not fix the problem. 

After much fiddling, the only workaround I could find was to abandon the broadcom STA drivers and use the b43 drivers. That entailed setting `networking.enableB43Firmware = true` in /etc/nixos/configuration.nix and adding `"b43"` as a kernel module in `/etc/nixos/hardware-configuration.nix`.

### Logs and other data

dmesg:
```
[  649.410190] ERROR @wl_notify_scan_status : 
[  649.410192] wlp2s0 Scan_results error (-22)
[ 1504.890387] ERROR @wl_notify_scan_status : 
[ 1504.890389] wlp2s0 Scan_results error (-22)
[ 1504.895270] ERROR @wl_cfg80211_detach : 
[ 1504.895273] NULL ndev->ieee80211ptr, unable to deref wl
 1525.370345] ERROR @wl_notify_scan_status : 
[ 1525.370348] wlp2s0 Scan_results error (-22)
[ 1530.375852] ERROR @wl_cfg80211_scan : 
[ 1530.375855] WLC_SCAN error (-22)
[ 1531.377117] ERROR @wl_cfg80211_scan : 
[ 1531.377121] WLC_SCAN error (-22)
[ 1532.378500] ERROR @wl_cfg80211_scan : 
[ 1532.378503] WLC_SCAN error (-22)
```
(Unfortunately, I can't guarantee that those are "clean" errors. They may have occurred when I was fiddling with other kernel modules via `modprobe`.)

uname -r:
```
4.14.34
```
modinfo wl
```
filename:       /run/current-system/kernel-modules/lib/modules/4.14.34/kernel/net/wireless/wl.ko
license:        MIXED/Proprietary
license:        MIXED/Proprietary
alias:          pci:v*d*sv*sd*bc02sc80i*
depends:        cfg80211
retpoline:      Y
name:           wl
vermagic:       4.14.34 SMP mod_unload 
parm:           passivemode:int
parm:           wl_txq_thresh:int
parm:           oneonly:int
parm:           piomode:int
parm:           instance_base:int
parm:           nompc:int
parm:           intf_name:string
```
nix-info -m:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132021.c0c5571ec1a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39151
