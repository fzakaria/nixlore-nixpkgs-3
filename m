From: "jparris" <jparris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtl-sdr does not install udev rules on NixOS
Date: Mon, 11 Feb 2019 05:37:12 +0000
Message-ID: <55552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55552
X-GitHub-Login: jparris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `rtl-sdr` [derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/rtl-sdr/default.nix) should create a udev rule called `99-rtl-sdr.rules`
```
postInstall = stdenv.lib.optionalString stdenv.isLinux ''
mkdir -p "$out/etc/udev/rules.d/"
cp ../rtl-sdr.rules "$out/etc/udev/rules.d/99-rtl-sdr.rules"
```

After adding `rtd-sdr` to my nixos config and rebuilding the `99-rtl-sdr.rules` isn't present.
```
gerd:nixos$ ls /etc/udev/rules.d/
00-path.rules     63-md-raid-arrays.rules    80-udisks2.rules
10-dm.rules       64-md-raid-assembly.rules  90-alsa-restore.rules
11-dm-lvm.rules   69-bcache.rules            90-zfs.rules
13-dm-disk.rules  69-vdev.rules              95-dm-notify.rules
60-zvol.rules     80-net-setup-link.rules    99-local.rules
```
and rtl_test fails under a normal user.
```
gerd:nixos$ rtl_test -t
Found 1 device(s):
  0:  , p▒▒, SN:

Using device 0: Generic RTL2832U OEM
usb_open error -3
Please fix the device permissions, e.g. by installing the udev rules file rtl-sdr.rules
Failed to open rtlsdr device #0.
```
But works as root
```
gerd:nixos$ sudo rtl_test -t
[sudo] password for parrisj:
Found 1 device(s):
  0:  Realtek, RTL2838UHIDIR, SN: 00000001

Using device 0: Generic RTL2832U OEM
Found Rafael Micro R820T tuner
Supported gain values (29): 0.0 0.9 1.4 2.7 3.7 7.7 8.7 12.5 14.4 15.7 16.6 19.7 20.7 22.9 25.4 28.0 29.7 32.8 33.8 36.4 37.2 38.6 40.2 42.1 43.4 43.9 44.5 48.0 49.6
[R82XX] PLL not locked!
Sampling at 2048000 S/s.
No E4000 tuner found, aborting.
```

### Steps to reproduce
1) add `rtl-sdr` to package in `/etc/nixos/configuration.nix`.
2) `nixos-rebuild switch`.
3) run `rtl_test -t` as a normal user.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
gerd:nixos$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev
copying path '/nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.2127.5225d4bf019 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(parrisj): `""`
 - channels(root): `"nixos-18.09.2127.5225d4bf019, nixos-unstable-19.03pre168781.929cc78363e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55552
