From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fully support large file on x86-32
Date: Fri, 02 Oct 2015 11:51:56 +0000
Message-ID: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need some feedback here.

I'm trying to run i686 nixos tests on my x64 machine. However the inodes on my filesystem are greater than 4gb hence I get this error:

```
Cannot resolve ctl dir path '/tmp/nix-build-vm-test-run-gnome3.drv-0/vde1.ctl': Value too 
large for defined data type
```

Which happens when tools (`vde_switch`) in this case, are not compiled with `-D_FILE_OFFSET_BITS=64`.

Also note that our stdenv tools also have problems when building nix packages itself, I sometimes see that error while building packages.

With this PR vde seems work fine on 64-bit filesystems, however somehow I broke qemu i686:

```
configure flags: --prefix=/nix/store/bb2db1gpi75zv2bd6zs5ga1vaga7mcq7-qemu-x86-only-2.4.0 --ena
ble-seccomp --smbd=smbd --audio-drv-list=alsa,pa,sdl, --sysconfdir=/etc --localstatedir=/var --
enable-spice --target-list=i386-softmmu,x86_64-softmmu --enable-linux-aio 
Disabling libtool due to broken toolchain support

ERROR: User requested feature libseccomp
       configure was not able to find it.
       Install libseccomp devel >= 2.1.1

builder for ‘/nix/store/cqjc0msqcg9fjf1zvybhkgrpjvp0pbgm-qemu-x86-only-2.4.0.drv’ failed with e
xit code 1
```

Now, before I keep digging and finding why qemu is failing to configure, do you have any hints on this? Is this the best way to patch software for 64-bit inode support? Why nobody else cared about this issue upstream? 

I don't want to run a 32-bit VM with nix inside to test i686 builds... especially because inside a VM, I don't think I will be able to run another VM.

Until we fix our i686 build tools to run on 64-bit filesystems I will personally ignore i686 hydra failures.

cc @vcunat @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10181
base-commit: 6e792bb395b1c26c91e6a21cc4a17fb8dabf94ab
