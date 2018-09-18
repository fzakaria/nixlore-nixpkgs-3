From: "mehuman" <mehuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libu2f-host not installing udev rules
Date: Tue, 18 Sep 2018 19:17:09 +0000
Message-ID: <46853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46853
X-GitHub-Login: mehuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After adding libu2f-host, no udev rule is installed.


### Steps to reproduce
Add package libu2f-host. Notice missing 70-u2f.rules.
Relevant line [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libu2f-host/default.nix#L17)

```
 ls /etc/udev/rules.d 
00-path.rules                     77-mm-haier-port-types.rules           77-mm-usb-serial-adapters-greylist.rules  90-libinput-model-quirks.rules
10-dm.rules                       77-mm-huawei-net-port-types.rules      77-mm-x22x-port-types.rules               95-dm-notify.rules
11-dm-lvm.rules                   77-mm-longcheer-port-types.rules       77-mm-zte-port-types.rules                95-upower-csr.rules
13-dm-disk.rules                  77-mm-mtk-port-types.rules             80-libinput-device-groups.rules           95-upower-hid.rules
63-md-raid-arrays.rules           77-mm-nokia-port-types.rules           80-mm-candidate.rules                     95-upower-wup.rules
64-md-raid-assembly.rules         77-mm-pcmcia-device-blacklist.rules    80-net-setup-link.rules                   97-hid2hci.rules
69-bcache.rules                   77-mm-platform-serial-whitelist.rules  80-udisks2.rules                          99-local.rules
77-mm-cinterion-port-types.rules  77-mm-simtech-port-types.rules         84-nm-drivers.rules
77-mm-dell-port-types.rules       77-mm-telit-port-types.rules           85-nm-unmanaged.rules
77-mm-ericsson-mbm.rules          77-mm-usb-device-blacklist.rules       90-alsa-restore.rules
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.65, NixOS, 18.03.133124.47b68dead3d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46853
