From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow boot in subdirectory of a partition (working, asking for agreement)
Date: Sat, 28 Jun 2014 15:47:51 +0000
Message-ID: <3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3111
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case is that I have a debian desktop, but I want to try out nixos natively, straight from boot without changing the partition layout.
What I did is installing nixos into /nixos (to make this happen I have bind mounted /nixos to /mnt).

In the following example I'm using /dev/sda6.
In configuration.nix:

```
  fileSystems."/" =
    { device = "/dev/myrealroot/nixos";
      fsType = "none";
      options = "bind";
    };

  boot.initrd.postDeviceCommands = ''
    mkdir -p /dev/myrealroot
    echo "/dev/sda6 /dev/myrealroot ext4 defaults,relatime" >> /etc/fstab
    mount /dev/myrealroot
  '';
```

To `nixos-install` there's a little problem, I want to generate grub files under /nixos/boot but I don't want to install grub anywhere.
I run `nixos-install` twice, the first time I enable grub to install in /dev/null, so that the initrd gets generated then fail at grub-install.
The second time I disable grub to make `nixos-install` success.

Now boot your system, enter grub shell and type `configfile (hd0,msdos6)/nixos/boot/grub/grub.cfg`.
Edit the grub line and change ONLY two lines, the vmlinuz and the initrd to point to `/nixos/nix/store/...` instead of `/nix/store`.
Boot!

As you can see, there are very few changes to make this happen, and I think it's an invaluable thing to have in nixos to allow users to install it easily and test it for real, without doing any backup or changing the partition layout.

Now I'd like to work on this issue by adding a `boot.rootSubdir` option, which adds the few missing stuff to make this happen. If you agree with having this feature, I'm going deep, @edolstra .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3111
