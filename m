From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ALSA restore udev rule not working
Date: Sun, 20 Jan 2019 21:15:18 +0000
Message-ID: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The udev rule that is supposed to restore ALSA state from `/var/lib/alsa/asound.state` does not seem to be working.

`alsa-store.service` correctly saves the ALSA state to `asound.state`, but it is not restored on boot. Running `udevadm test /sys/devices/pci0000:00/0000:00:1b.0/sound/card0/controlC0` gives this output:
```
calling: test
version 239
This program is for debugging only, it does not run any program
specified by a RUN key. It may show incorrect results, because
some values may be different, or not available at a simulation run.

Load module index
Created link configuration context.
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/00-path.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/01-md-raid-creating.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/10-dm.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/11-dm-lvm.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/13-dm-disk.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/50-udev-default.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-block.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-cdrom_id.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-drm.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-evdev.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-input-id.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-alsa.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-input.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-storage-tape.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-storage.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-v4l.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-sensor.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-serial.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/60-zvol.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/63-md-raid-arrays.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/64-btrfs.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/64-md-raid-assembly.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/69-bcache.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/69-md-clustered-confirm-device.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/69-vdev.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/70-joystick.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/70-mouse.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/70-power-switch.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/70-touchpad.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/70-uaccess.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/71-seat.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/73-seat-late.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/75-net-description.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/75-probe_mtd.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/78-sound-card.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/80-drivers.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/80-net-setup-link.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/80-udisks2.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/89-alsa-ucm.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/90-alsa-restore.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/90-vconsole.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/90-zfs.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/95-dm-notify.rules
Reading rules file: /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/99-local.rules
Reading rules file: /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/99-systemd.rules
rules contain 49152 bytes tokens (4096 * 12 bytes), 19552 bytes strings
2356 strings (35022 bytes), 1600 de-duplicated (16227 bytes), 757 trie nodes used
GROUP 17 /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/50-udev-default.rules:43
IMPORT builtin 'path_id' /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-alsa.rules:11
LINK 'snd/by-path/pci-0000:00:1b.0' /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/60-persistent-alsa.rules:12
RUN 'uaccess' /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/73-seat-late.rules:17
ATTR '/sys/devices/pci0000:00/0000:00:1b.0/sound/card0/controlC0/../uevent' writing 'change' /nix/store/i2kkikrn30mfcm7v84cb840dnc4bm50c-systemd-239/lib/udev/rules.d/78-sound-card.rules:5
RUN '/nix/store/nc2970g9gzhfiz2v6z10i7jbmbib7qy1-alsa-utils-1.1.7/sbin/alsactl restore $attr{device/number}' /nix/store/0p6zrmkfnnq1c0yx7xfymlwsqjsl7h6d-udev-rules/90-alsa-restore.rules:5
handling device node '/dev/snd/controlC0', devnum=c116:6, mode=0660, uid=0, gid=17
preserve permissions /dev/snd/controlC0, 020660, uid=0, gid=17
preserve already existing symlink '/dev/char/116:6' to '../snd/controlC0'
found 'c116:6' claiming '/run/udev/links/\x2fsnd\x2fby-path\x2fpci-0000:00:1b.0'
creating link '/dev/snd/by-path/pci-0000:00:1b.0' to '/dev/snd/controlC0'
preserve already existing symlink '/dev/snd/by-path/pci-0000:00:1b.0' to '../controlC0'
ACTION=add
DEVLINKS=/dev/snd/by-path/pci-0000:00:1b.0
DEVNAME=/dev/snd/controlC0
DEVPATH=/devices/pci0000:00/0000:00:1b.0/sound/card0/controlC0
ID_PATH=pci-0000:00:1b.0
ID_PATH_TAG=pci-0000_00_1b_0
MAJOR=116
MINOR=6
PATH=/nix/store/1spfmb1dgfl1216bi442kh1fnp153vsf-udev-path/bin:/nix/store/1spfmb1dgfl1216bi442kh1fnp153vsf-udev-path/sbin
SUBSYSTEM=sound
TAGS=:uaccess:
USEC_INITIALIZED=65985748
run: 'uaccess'
run: '/nix/store/nc2970g9gzhfiz2v6z10i7jbmbib7qy1-alsa-utils-1.1.7/sbin/alsactl restore 0'
Unload module index
Unloaded link configuration context.
```

Manually running `/nix/store/nc2970g9gzhfiz2v6z10i7jbmbib7qy1-alsa-utils-1.1.7/sbin/alsactl restore 0` correctly restores the state.

### Steps to reproduce

1. Change mixer volumes
2. Reboot
3. Observe that volumes are not preserved

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 19.03pre164475.9ad20275d44-localpkgs (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(ben): `""`
 - channels(root): `"machines.HP-Z420.channel"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/machines.HP-Z420.channel/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54387
