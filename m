From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to set LoaderSystemToken EFI variable: Invalid argument
Date: Tue, 10 Dec 2019 20:28:57 +0000
Message-ID: <75457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75457
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I do `nixos-rebuild switch` or `nixos-rebuilt boot`, the build succeeds and I change generations, but in either case on reboot, my changes are gone. This is a continuation of this [discourse thread](https://discourse.nixos.org/t/login-shell-not-changing/4879/6).

**To Reproduce**
Steps to reproduce the behavior:
0. See that zsh is not in `/etc/shells`
1. `nixos-rebuild switch`
2. verify that zsh is now in `/etc/shells`
3. reboot
4. see that zsh is now gone from `/etc/shells`

**Expected behavior**
The generation should persist past reboot.

**Additional context**
From [this comment](https://www.reddit.com/r/NixOS/comments/8jfuuw/configuration_not_taking/dz082i1?utm_source=share&utm_medium=web2x), I thought it might be worth trying `sudo nixos-rebuild boot --install-bootloader` which gives the following error:
```
Created "/boot/EFI/Linux".
Copied "/nix/store/qjnhav18gi6ry63cbkni4fh36kq13v32-systemd-243/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/qjnhav18gi6ry63cbkni4fh36kq13v32-systemd-243/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Created "/boot/c34158abdaad4e9e9f785ef7ce6a84d1".
Random seed file /boot/loader/random-seed successfully written (512 bytes).
Failed to set LoaderSystemToken EFI variable: Invalid argument
Traceback (most recent call last):
  File "/nix/store/bmb1711cnkd2m8pzbgwgib70075jycjz-systemd-boot-builder.py", line 240, in <module>
    main()
  File "/nix/store/bmb1711cnkd2m8pzbgwgib70075jycjz-systemd-boot-builder.py", line 197, in main
    subprocess.check_call(["/nix/store/qjnhav18gi6ry63cbkni4fh36kq13v32-systemd-243/bin/bootctl", "--path=/boot", "install"])
  File "/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python3.7/subprocess.py", line 363, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/qjnhav18gi6ry63cbkni4fh36kq13v32-systemd-243/bin/bootctl', '--path=/boot', 'install']' returned non-zero exit status 1.
```
I found this bug report from an [arch user](https://bbs.archlinux.org/viewtopic.php?id=249348), but no resolution. Not sure if related to my situation.

There's plenty of space on my disks:
```
> df -h
devtmpfs                  6.3G     0  6.3G   0% /dev
tmpfs                      63G     0   63G   0% /dev/shm
tmpfs                      32G  9.8M   32G   1% /run
tmpfs                      63G  624K   63G   1% /run/wrappers
/dev/disk/by-label/nixos  203G  119G   75G  62% /
tmpfs                      63G     0   63G   0% /sys/fs/cgroup
/dev/sdb1                 916G  520G  350G  60% /data
/dev/sda2                 511M  200M  312M  40% /boot
tmpfs                      13G     0   13G   0% /run/user/175
tmpfs                      13G   12K   13G   1% /run/user/1000
```
**Metadata**
I am building against `3140fa89c51233397f496f49014f6b23216667c2` (Dec 5 unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75457
