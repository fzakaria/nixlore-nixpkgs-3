From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Sun, 21 Aug 2016 17:00:53 +0000
Message-ID: <9735.c241268885@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-241268885
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this yesterday and it's working now. Since I couldn't find a guide for this I just did this in an ad-hoc kind of way:

# Step by step guide
1. Install VirtualBox and boot up the NixOS installer ISO (for this guide I'm going to assume the name to be `NixOS`)
2. Install NixOS into VirtualBox [following the official manual](https://nixos.org/nixos/manual/index.html#sec-installation) (requires about 1.5 GiB VDI disk space)
3. Optionally test NixOS in VirtualBox, then stop the VM
4. Open the directory of the VDI in a terminal and run: `VBoxManage internalcommands converttoraw NixOS.vdi NixOS.img`  
   (this will convert the VDI into a raw disk image that can be mounted) [[source](https://geekwentfreak-raviteja.rhcloud.com/blog/2011/08/09/mount-virtualbox-image-vdi-on-linux/)]
5. Set up a partitioned loop back disk using the raw disk image: `sudo losetup -P /dev/loop0 NixOS.img`
6. Mount the first partition of the loopback image: `sudo mount /dev/loop0p1 /mnt`
7. Create an empty LXC image: `sudo lxc-create --name nixos --template=none` [[source](https://snikt.net/blog/2014/03/22/convert-kvm-image-to-lxc-container/)]
8. Copy the contents of the NixOS installation into the container root filesystem directory: `sudo rsync -av /mnt/* /var/lib/lxc/nixos/rootfs/`
9. Edit the container configuration in _/var/lib/lxc/nixos/config_ and at least set  
   (without it won't properly start, complete example file below)
   - `lxc.aa_allow_incomplete = 1`
   - `lxc.init_cmd = /nix/var/nix/profiles/system/init`
   - `lxc.mount = /var/lib/lxc/nixos/fstab`
10. Create the file _/var/lib/lxc/nixos/fstab_ and add at least this line to work around [some weird issue](https://github.com/NixOS/nixpkgs/commit/dd98b6fb9f35544201ed66733af40ff822ba8c36):
     - `tmpfs run     tmpfs   rw,nodev,size=255648k,mode=755  0       0`
11. Boot up the container: `lxc-start -F -n nixos`
12. Inject root shell into container: `lxc-attach -n nixos`  
       In the shell:
    1. Edit _/etc/nixos/configuration.nix_ using `nano`: `nano /etc/nixos/configuration.nix`
       - Enable container mode: `boot.isContainer = true;`
       - Make sure GRUB is disabled: `boot.loader.grub.enable = false;`
    2. Apply new configuration: `nixos-rebuild switch`
       - If network access doesn't work run this one-time hack to get networking to work before trying again:
         `systemctl stop dhcpcd && dhcpcd eth0`

Suggestions on how to make this shorter (particularly on how to not having to use a VM at all) are appreciated.

# Example container configuration

```
# Template used to create this container: /usr/share/lxc/templates/lxc-debian
# Parameters passed to the template:
# For additional config options, please look at lxc.container.conf(5)
lxc.network.type = veth
lxc.network.flags = up
lxc.network.link = lxcbr0
lxc.network.hwaddr = 00:00:00:00:00:00 # CHANGE ME
# Common configuration
lxc.include = /usr/share/lxc/config/debian.common.conf
lxc.aa_allow_incomplete = 1
# Container specific configuration
lxc.arch = amd64
lxc.rootfs = /var/lib/lxc/nixos/rootfs
lxc.utsname = nixos
lxc.mount = /var/lib/lxc/nixos/fstab
lxc.init_cmd = /nix/var/nix/profiles/system/init
```
