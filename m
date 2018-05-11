From: "Andrei-Pozolotin" <Andrei-Pozolotin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-nspawn can not start nixos-on-nixos
Date: Fri, 11 May 2018 15:52:17 +0000
Message-ID: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367
X-GitHub-Login: Andrei-Pozolotin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

attempt to start nixos-on-nixos
via [systemd-nspawn](https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html)
fails with error in [nspawn.c](https://github.com/systemd/systemd/blob/master/src/nspawn/nspawn.c#L3924):
```
Directory /nix/store/xc7npmnz5ncvw795p9z1xsy4bk3m7spl-nixos-system-nixos-18.03.132304.45cd6090d9a doesn't look like an OS root directory (os-release file is missing). Refusing.
```
despite `os-release` apparently present, although as symlink:
```
ls -las /root/tester/etc/os-release 
0 lrwxrwxrwx 1 root root 58 Jan  1  1970 /root/tester/etc/os-release -> /nix/store/f5nj4avyxmrc4cf36aab17a474vdb36r-etc-os-release
```
### Steps to reproduce

1. given basic `/root/config.nix`:
```
{ config, pkgs, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
    #      ./hardware-configuration.nix
    ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  fileSystems."/".device = "/dev/invalid" ;
  system.stateVersion = "18.09";
}
```
2. produce system image:
```
nix build -f '<nixpkgs/nixos>' system -I nixos-config=/root/config.nix -o /root/tester
```
3. now try to instantiate:
```
systemd-nspawn --boot --directory=/root/tester
```
## Technical details

nixos:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131792.becbe4dbe16 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
systemd:
```
systemd 237
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN -PCRE2 default-hierarchy=hybrid
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40367
