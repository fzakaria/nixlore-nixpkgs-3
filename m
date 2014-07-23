From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot from USB fails on Asus VivoPC
Date: Wed, 23 Jul 2014 03:10:01 +0000
Message-ID: <3350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3350
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the guide[1] I tried to install the current suggested NixOS[2] onto an Asus VivoPC desktop using a USB stick.

Through the GUI I disabled fast boot and secure boot, then chose to boot from the USB drive. 

I then selected "NixOS LiveCD" and NixOS tried to boot, but after printing dozens of messages of this form:

```
.File descriptor 3 (/nix/store/h2p [...] b1g-initrd-fsinfo) leaked on lvm invocation. Parent PID 1: /nix/store/gfm [...] az4
    No volume groups found
```

it crashed with this message:

```
mounting /dev/root on /...
mount: mounting /dev/root on /mnt-root/ failed: No such file or directory

An error occured in stage 1 of the boot process, which must mount the root filesystem on `/mnt-root' and then start stage 2. Press one of the following keys:

    r) to reboot immediately
    *) to ignore the error and continue
```

(I transcribed this carefully by hand but there may be errors.)

[1] [Installing NixOS from a USB stick](https://nixos.org/w/index.php?title=Installing_NixOS_from_a_USB_stick&oldid=22883#Using_Unetbootin)

[2] nixos-graphical-14.04.376.f6ad69a-x86_64-linux.iso

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3350
