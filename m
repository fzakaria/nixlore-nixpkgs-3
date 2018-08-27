From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 02:45:51 +0000
Message-ID: <39329.c416099164@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416099164
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on the aarch64 community box I am seeing issues, and they seem consistent.

Partial output of `nix-build nixos/tests/initrd-network-ssh/default.nix -A predictable`
```
server#
server# <<< NixOS Stage 1 >>>
server#
server# loading module virtio_balloon...
server# modprobe: FATAL: Module virtio_balloon not found in directory /lib/modules/4.14.66
server# loading module virtio_console...
server# modprobe: FATAL: Module virtio_console not found in directory /lib/modules/4.14.66
server# loading module virtio_rng...
server# [    1.824348] random: fast init done
server# [    1.828758] random: crng init done
server# loading module dm_mod...
server# [    1.850868] device-mapper: ioctl: 4.37.0-ioctl (2017-09-20) initialised: dm-devel@redhat.com
server# loading module af_packet...
server# modprobe: FATAL: Module af_packet not found in directory /lib/modules/4.14.66
server# running udev...
server# [    1.886406] systemd-udevd[141]: starting version 239
server# [    1.898005] usb 1-1: new high-speed USB device number 2 using ehci-pci
server# [    2.033234] virtio_net virtio0 enp0s1: renamed from eth0
server# [    2.075432] input: QEMU QEMU USB Keyboard as /devices/platform/3f000000.pcie/pci0000:00/0000:00:08.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input1
server# [    2.086893] virtio_net virtio1 enp0s2: renamed from eth1
server# [    2.162322] hid-generic 0003:0627:0001.0001: input: USB HID v1.11 Keyboard [QEMU QEMU USB Keyboard] on usb-0000:00:08.0-1/input0
server# kbd_mode: KDSKBMODE: Inappropriate ioctl for device
server# %Gipconfig: ens4: SIOCGIFINDEX: No such device
server# ipconfig: no devices to configure
server# bringing up network interface enp0s1...
server# bringing up network interface enp0s2...
server# bringing up network interface lo...
server# [    2.306066] usb 1-2: new high-speed USB device number 3 using ehci-pci
server# acquiring IP address via DHCP...
server# udhcpc: SIOCGIFINDEX: No such device
server# [    2.473022] input: QEMU QEMU USB Tablet as /devices/platform/3f000000.pcie/pci0000:00/0000:00:08.0/usb1/1-2/1-2:1.0/0003:0627:0001.0002/input/input2
server# [    2.489920] hid-generic 0003:0627:0001.0002: input: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:08.0-2/input0
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
error: interrupted by the user

```
`-A unpredictable` is fine though.

* * *

[I got a "complete" output here](https://gist.github.com/86072fdd9fce9beaa4c940594b5f400a), though unsurprisingly it matches with ofborg's output (and IIRC they do run on the same hardware). So it's not strictly because of ofborg, but either the configuration of the specific machine or some random luck factor?
