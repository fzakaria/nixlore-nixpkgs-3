From: "ianweatherhogg" <ianweatherhogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 17.09.3023 installation via qemu fails to boot installer (Ubuntu 16.04.03 LTS)
Date: Thu, 01 Mar 2018 10:08:02 +0000
Message-ID: <36134.c369542629@nixpkgs.nixlore.dev>
In-Reply-To: <36134@nixpkgs.nixlore.dev>
References: <36134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36134#issuecomment-369542629
X-GitHub-Login: ianweatherhogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have `nixos` working via `QEMU/libvirt` on `archlinux`. Looking at my command history...

Create image.

```bash
qemu-img create -f qcow2 /common/Containers/pool/nixos.qcow2 12G
```
Install

```bash
qemu-system-x86_64 -m 2056 -hda /common/Containers/pool/nixos.qcow2 -cdrom /data/iso/nixos-minimal-17.09.2853.b222a0713f4-x86_64-linux.iso -boot d -vnc :1 -enable-kvm
```
Note the `-vnc` flag to view via `vncviewer`.

Install via your own method but I did ...

Via `vncviwer` I used [this](https://github.com/somlor/nixos-vultr-bootstrap) to bootstrap my installation. I know it's tailored for `Vultr` install (I have a `Vulr` account and used this script to install `nixos` successfully) but found it worked with `QEMU`. I think you need to tweak `/dev/vda` (and reflect this in `configuration.nix`at `boot.load.grub.device`) and naturally use your own generated keys. Tinker with `configuration.nix` if need be.

Powerdown and boot into fresh install.

```bash
qemu-system-x86_64 -m 2056 -hda /common/Containers/pool/nixos.qcow2 -vnc :1 -enable-kvm
```
This method only allows login over `ssh` and I couldn't identify the `ip` address of the instance/guest. This can be rectified by importing into `libvirt` and following the `dns` tweak by modifying `/etc/nsswitch.conf` as described on the `archlinux` [wiki](https://wiki.archlinux.org/index.php/libvirt). (`libvirt` has been added).

```bash
hosts: files libvirt dns myhostname
```
This allows `guest` images to be referenced by their name in lieu of their `ip` addresses.

Importing into `libvirt`.

```bash
virt-install  --name nixos --ram 2048 --vcpus="1,maxvcpus=2" --connect qemu:///system --disk path="/common/Containers/pool/nixos.qcow2",device=disk,bus=virtio,format=qcow2 --network="network=default"  --os-type linux  --os-variant generic  --noautoconsole --console pty,target_type=serial  --graphics vnc,listen=0.0.0.0 --import
```
Start via `virsh`

```
virsh -c qemu:///system start nixos
```
`ssh` in.

```bash
ssh ian@nixos
```
