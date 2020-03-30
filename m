From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Mon, 30 Mar 2020 13:36:52 +0000
Message-ID: <81459.c606003534@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-606003534
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got it working using the following setup `virtualisation.libvirtd.enable = true;` in `/etc/nixos/configuration.nix` and by using the following qemu configuration:

```
#!/usr/bin/env bash

sudo ip tuntap add dev tap0 mode tap
sudo ip link set tap0 up promisc on
sudo ip link set dev virbr0 up
sudo ip link set dev tap0 master virbr0

sudo chmod 666 /dev/net/tun /dev/kvm
qemu-system-x86_64 \
  -m 20G -hda FreeBSD-13.0-CURRENT-amd64.qcow2 -smp $(nproc) -enable-kvm \
  -cpu host -display curses \
  -device virtio-rng-pci \
  -netdev tap,id=net0,ifname=tap0,script=no,downscript=no \
  -device virtio-net,id=net0,netdev=net0 \
```

The FreeBSD Image I got from https://download.freebsd.org/ftp/snapshots/VM-IMAGES/13.0-CURRENT/amd64/Latest/
