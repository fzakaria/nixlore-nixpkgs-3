From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A question about kernel module configs and it not being found on Live CD
Date: Mon, 09 Nov 2015 08:02:08 +0000
Message-ID: <10912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10912
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the kernel module `configs`?

I noticed it being mentioned here: https://github.com/NixOS/nixpkgs/issues/6444#issuecomment-75075591

The reason I ask is because running the below on the Live CD:

```
systemctl status systemd-modules-load
```

Shows:

```
nixos systemd-modules-load[482]: Failed to find module 'configs'
```

Inside `/etc/modules-load.d/nixos.conf` shows `configs` as one of the modules scheduled to be loaded at boot.

It appears to be specified here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/kernel.nix#L161

I googled around and got no information on this kernel module, and why it isn't found on the Live CD?

Running `modprobe configs` or `modinfo configs` shows nothing.

--EDIT--

I found this: https://wiki.gentoo.org/wiki/Kernel/IKCONFIG_Support

Still no idea why `configs` is not available in the Live CD then?

According to the gentoo docs, a `/proc/config.gz` should exist if IKCONFIG is built into the kernel. And this file does exist on the Live CD. Does this mean that the kernel that NixOS is running on already has `configs` module already built in, and hence doesn't require loading it as a loadable module on boot?

Running `zcat /proc/config.gz | grep IKCONFIG` shows that the current kernel has IKCONFIG built in, hence there's no need to load the `configs` module manually. So can we remove it from here? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/kernel.nix#L161 That way I can minimise my systemctl errors on startup.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10912
