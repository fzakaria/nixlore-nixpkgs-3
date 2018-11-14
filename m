From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Very slow boot with multiple non-root LVM vols) stage-1-init.sh haphazardly executes vgchange
Date: Wed, 14 Nov 2018 11:40:12 +0000
Message-ID: <50346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50346
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh

This function is running vgchange multiple times every boot, and my system doesn't even need lvm volumes to boot. My root filesystem is just btrfs on a disk, no lvm.

```sh
waitDevice() {
    local device="$1"

    # USB storage devices tend to appear with some delay.  It would be
    # great if we had a way to synchronously wait for them, but
    # alas...  So just wait for a few seconds for the device to
    # appear.
    if test ! -e $device; then
        echo -n "waiting for device $device to appear..."
        try=20
        while [ $try -gt 0 ]; do
            sleep 1
            # also re-try lvm activation now that new block devices might have appeared
            lvm vgchange -ay
            # and tell udev to create nodes for the new LVs
            udevadm trigger --action=add
            if test -e $device; then break; fi
            echo -n "."
            try=$((try - 1))
        done
        echo
        [ $try -ne 0 ]
    fi
}
```

The line causing the function to run is 

```sh
    if test -z "$pseudoDevice" && ! waitDevice "$device"; then
```

every boot, I have to wait for this, and I see output like this during Stage 1
```
  1 logical volume(s) in volume group "chase" now active
  6 logical volume(s) in volume group "libvirt" now active
  1 logical volume(s) in volume group "chase" now active
  6 logical volume(s) in volume group "libvirt" now active
  1 logical volume(s) in volume group "chase" now active
  6 logical volume(s) in volume group "libvirt" now active
  1 logical volume(s) in volume group "chase" now active
  6 logical volume(s) in volume group "libvirt" now active
```


-----

I'm sure this can be reproduced by anyone who has a similar setup to me. I am guessing that my setup is rare enough I might be the first person to have noticed this. I use LVM but not for my primary disk which NixOS resides on. If my system needed to access these LVM disks to boot, then this behavior would probably be fine, but since that's not the case, it's irritating that I need to wait for this script while booting.

-----

I'm not sure what an appropriate fix would be. For now, I am just removing the vgchange line because it's unnecessary for me. 

It might be helpful to either only run vgchange for critical system devices that actually use lvm, or have an option to disable lvm in initrd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50346
