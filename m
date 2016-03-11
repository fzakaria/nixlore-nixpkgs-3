From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 instance bricked after nixos-rebuild switch --upgrade (unstable channel)
Date: Fri, 11 Mar 2016 17:28:12 +0000
Message-ID: <13839.c195466417@nixpkgs.nixlore.dev>
In-Reply-To: <13839@nixpkgs.nixlore.dev>
References: <13839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13839#issuecomment-195466417
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have some `postDeviceCommands` in my initrd

```
echo "starting device mapper and LVM..."
lvm vgchange -ay

if test -n "$debug1devices"; then fail; fi


if [ -e /dev/xvda ] && [ -e /dev/xvda1 ]; then
  TMPDIR=/run sh $(type -P growpart) /dev/xvda 1
  udevadm settle
fi

# Force udev to exit to prevent random "Device or resource busy
# while trying to open /dev/xvda" errors from fsck.
udevadm control --exit || true
kill -9 -1

# Hacky!!! fuse hard-codes the path to mount
mkdir -p /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-2.27.1/bin
ln -s $(which mount) /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-2.27.1/bin
ln -s $(which umount) /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-2.27.1/bin
```

The `filesystems` config is simple (from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-image.nix):

```
fileSystems."/" = {
      device = "/dev/disk/by-label/nixos";
      autoResize = true;
    };
```

Now I've found a commit in master https://github.com/NixOS/nixpkgs/commit/ed5920ec6552be6a1e03b15a21db9f3c792898eb which removes the `kill -9 -1` line. I think this is the root cause of system not booting, but I don't know how to make system bootable again (do I have to patch initrd?)
