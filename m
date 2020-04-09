From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Luks: module aes_x86_64 not found in linux kernel
Date: Thu, 09 Apr 2020 19:58:39 +0000
Message-ID: <84842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84842
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After updating my nixos-unstable channel to revision [39247f8](https://github.com/NixOS/nixpkgs/commit/39247f8d04c04b3ee629a1f85aeedd582bf41cac), I ran `nixos-rebuild switch` and saw the following error in the build log (it didn't fail the build):
```
modprobe: FATAL: Module aes_x86_64 not found in directory /nix/store/...-linux-5.4.30-modules/lib/modules/5.4.30
...
Warning: the new NixOS configuration has an ‘init’ that is incompatible with the current configuration.
The new configuration won't take effect until you reboot the system.
warning: error(s) occurred while switching to the new configuration
```
According to [this report](https://bugs.archlinux.org/task/64721),
> The module [aes_x86_64] was removed with 5.4 [1] as it was slower than the generic implementation.

My setup uses luks to encrypt the root drive, and `aes_x86_64` is one of the modules listed in [boot.initrd.luks.cryptoModules](https://github.com/NixOS/nixpkgs/blob/955b44b3bdcb50d19b94117233a19552aebbb90e/nixos/modules/system/boot/luksroot.nix#L464-L471), described as:

> A list of cryptographic kernel modules needed to decrypt the root device(s).
> The default includes all common modules.

This leads me to believe that if I were to reboot, it would fail to decrypt the drive.
(Since I don't want to brick my system, I've rolled back the channel update and rebuilt.)

My best guess is that omitting `aes_x86_64` from `cryptoModules` (depending on the kernel version) would fix this, but I'm out of my depth.

**To Reproduce**

1. Encrypt drive with luks
2. Build against a nixpkgs revision with linux kernel < 5.4.1
```
nixos-rebuild -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f7b45fdfdc1537ab0d4e232a800e344f954e03c5.tar.gz switch
```
3. Rebuild against a nixpkgs revision with linux kernel >= 5.4.1
```
nixos-rebuild -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/3aa308a680d8d30893d036d1ef84958048d03879.tar.gz switch
```
**Expected behavior**

Successful rebuild without warning of missing module, and successful reboot, decrypting the encrypted drive.

**Additional context**

When I [initially installed NixOS](https://github.com/ivanbrennan/installing-NixOS/blob/d864b01bf87e2545dc4fa17d574754311192201c/xps13.md#encryption) and set up the encryption, I ran:
```
cryptsetup luksFormat /dev/nvme0n1p2
cryptsetup luksOpen /dev/nvme0n1p2 crypted
```
and added the following to my configuration.nix:
```
boot.initrd.luks.devices = [
  {
    name = "root";
    device = "/dev/disk/by-uuid/<UUID here>";
    preLVM = true;
  }
];
```
The relevant portion of the failed build log:
[nixos-linux-kernel-5.4.30-build.log](https://github.com/NixOS/nixpkgs/files/4458288/nixos-linux-kernel-5.4.30-build.log)

**Metadata**

Note that I rolled back the channel update, so the the channel listed below is not referencing a problematic revision. The revision my channel was referencing when the issue occurred is  39247f8d04c04b3ee629a1f85aeedd582bf41cac.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.09pre188690.8746c77a383 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188690.8746c77a383"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- linuxPackages
- linux
# a list of nixos modules affected by the problem
module:
- boot.initrd.luks.cryptoModules
- boot.initrd.luks.devices
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84842
