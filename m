From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Fri, 06 Dec 2019 04:15:58 +0000
Message-ID: <73804.c562425388@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-562425388
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor Yes I do see it. Here is the output of `journalctl -u systemd-udevd`:

```
-- Logs begin at Fri 2019-12-06 14:57:10 AEDT, end at Fri 2019-12-06 15:15:04 AEDT. --
Dec 06 14:57:10 formbay-ml-netboot systemd-udevd[1055]: /nix/store/1nvfl99xv5p6fnsj7hhwgwr7s8znyzxg-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
Dec 06 14:57:10 formbay-ml-netboot systemd-udevd[1055]: /nix/store/1nvfl99xv5p6fnsj7hhwgwr7s8znyzxg-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
Dec 06 14:57:10 formbay-ml-netboot systemd-udevd[1055]: /nix/store/1nvfl99xv5p6fnsj7hhwgwr7s8znyzxg-udev-rules/99-local.rules:15 Invalid value "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'" for RUN (char 101: invalid substitution type), ignoring, but please fix it.
Dec 06 14:57:10 formbay-ml-netboot systemd-udevd[1055]: /nix/store/1nvfl99xv5p6fnsj7hhwgwr7s8znyzxg-udev-rules/99-local.rules:16 Invalid value "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-modeset c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 254'" for RUN (char 106: invalid substitution type), ignoring, but please fix it.
Dec 06 14:57:10 formbay-ml-netboot systemd-udevd[1055]: /nix/store/1nvfl99xv5p6fnsj7hhwgwr7s8znyzxg-udev-rules/99-local.rules:17 Invalid value "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia%n c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) %n'" for RUN (char 100: invalid substitution type), ignoring, but please fix it.
Dec 06 14:57:10 formbay-ml-netboot systemd-udevd[1055]: /nix/store/1nvfl99xv5p6fnsj7hhwgwr7s8znyzxg-udev-rules/99-local.rules:18 Invalid value "/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'" for RUN (char 102: invalid substitution type), ignoring, but please fix it.
Dec 06 14:57:10 formbay-ml-netboot systemd[1]: Started udev Kernel Device Manager.
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1160]: checking bus 1, device 6: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-11/1-11.4"
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1158]: checking bus 1, device 3: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-11/1-11.1"
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1159]: checking bus 1, device 5: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-11/1-11.3"
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1162]: checking bus 1, device 4: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-11/1-11.2"
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1160]: bus: 1, device: 6 was not an MTP device
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1158]: bus: 1, device: 3 was not an MTP device
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1159]: bus: 1, device: 5 was not an MTP device
Dec 06 14:57:11 formbay-ml-netboot mtp-probe[1162]: bus: 1, device: 4 was not an MTP device
Dec 06 14:57:11 formbay-ml-netboot systemd-udevd[1107]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Dec 06 14:57:11 formbay-ml-netboot systemd-udevd[1102]: Using default interface naming scheme 'v243'.
Dec 06 14:57:11 formbay-ml-netboot systemd-udevd[1102]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Dec 06 14:57:11 formbay-ml-netboot systemd-udevd[1107]: Using default interface naming scheme 'v243'.
Dec 06 14:57:12 formbay-ml-netboot systemd-udevd[1107]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Dec 06 14:57:12 formbay-ml-netboot systemd-udevd[1102]: eth0: Process '/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/eth0/use_tempaddr'' failed with exit code 1.
Dec 06 14:57:12 formbay-ml-netboot systemd-udevd[1107]: eth1: Process '/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/eth1/use_tempaddr'' failed with exit code 1.
Dec 06 14:57:13 formbay-ml-netboot systemd-udevd[1114]: Using default interface naming scheme 'v243'.
Dec 06 14:57:13 formbay-ml-netboot systemd-udevd[1093]: nvidia: Process '/nix/store/506nnycf7nk22x7n07mjjjl2g8nifpda-bash-4.4-p23/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'' failed with exit code 1.
Dec 06 14:57:20 formbay-ml-netboot systemd-udevd[1104]: Using default interface naming scheme 'v243'.
Dec 06 14:57:20 formbay-ml-netboot systemd-udevd[1142]: Using default interface naming scheme 'v243'.
Dec 06 14:57:20 formbay-ml-netboot systemd-udevd[1142]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Dec 06 14:57:20 formbay-ml-netboot systemd-udevd[1104]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Dec 06 14:57:54 formbay-ml-netboot systemd-udevd[3407]: Using default interface naming scheme 'v243'.
Dec 06 14:57:54 formbay-ml-netboot systemd-udevd[3407]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
```

What do these logs mean in relation to X server?

X server is complaining it cannot find the display.
