From: "sasoiliev" <sasoiliev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install/nixos-rebuild fails with "Out of memory" on systems with 512MB RAM
Date: Mon, 13 Apr 2020 13:29:44 +0000
Message-ID: <85148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85148
X-GitHub-Login: sasoiliev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
512MB of RAM seem to be insufficient for a successful NixOS installation via the installer. Bumping the memory size of the VM from the steps to reproduce below ends up in a successful installation, but bringing the memory back down to 512MB renders the VM unable to do `nixos-rebuild switch` (fails with `error: unable to fork: Cannot allocate memory`).

Even though 512MB is quite low by today's standards, there are still use cases where you don't really need more than that (e.g., I discovered this while building a VM that will act as a Wireguard VPN endpoint for a couple of boxes doing just routing between them).

I didn't find any requirements in the NixOS Manual regarding the amount of memory needed. I would suggest adding this in the documentation at minimum. (I can try to submit a PR if the project maintainers agree with my suggestion.)

(Apologies if this is a known problem, I couldn't find an existing issue describing it.)

**To Reproduce**
Steps to reproduce the behavior:
1. Create a qemu disk image: `qemu-img create /tmp/nixos.img 8G`
2. Start a qemu VM with 512MB RAM and the NixOS minimal ISO: `qemu-kvm -m 512M -drive file=/tmp/nixos.img -cdrom ~/Downloads/nixos-minimal-19.09.1957.57c35c63004-x86_64-linux.iso`
3. Create a Linux partition through `sudo fdisk`
4. Create a filesystem: `sudo mkfs.ext4 /dev/sda1`
5. Mount the partition under `/mnt`: `sudo mount /dev/sda1 /mnt`
6. Generate the NixOS config: `sudo nixos-generate-config --root /mnt`
7. Set the GRUB boot device - in `/mnt/etc/nixos/configuration.nix` uncomment the `boot.loader.grub.device` setting
8. Run the installer: `sudo nixos-install --root /mnt`

**Actual behavior**
The installation fails with:
```
building the configuration in /mnt/etc/nixos/configuration.nix...
[  103.481160] Out of memory: Kill process 891 (nix) score 749 or sacrifice child
[  103.481676] Killed process 891 (nix) total-vm:494588kB, anon-rss:371860kB, file-rss:0kB, shmem-rss:8kB
/run/current-system/sw/bin/nixos-install: line 99:   891 Killed                       ...
```

**Expected behavior**
The NixOS installer completes successfully.

**Metadata**
```
- system: `"x86_64-linux"`
- host os: `Linux 4.19.98, NixOS, 19.09.1957.57c35c63004 (Loris)`
- multi-user: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.2`
- channels(root): `"nixos-19.09.1957.57c35c63004"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85148
