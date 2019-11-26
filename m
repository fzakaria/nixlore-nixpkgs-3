From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't continue boot with missing LUKS disk
Date: Tue, 26 Nov 2019 17:01:21 +0000
Message-ID: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When booting a NixOS config with an inessential LUKS disk, the boot will fail if the disk is not present. Attempting to continue the boot will cause a kernel panic due to `init` trying to exit.

**To Reproduce**
```
# configuration.nix
{ pkgs, lib, ... }: {
  # Override because virtualisation removes it
  boot.initrd.luks.devices = lib.mkOverride (-1) {
    doesnt-exist.device = "/dev/disk/by-id/doesnt-exist";
  };
  services.mingetty.autologinUser = "root";
  nix.nixPath = ["nixpkgs=${pkgs.path}"];
}
```
```
$ nix run -I nixpkgs=channel:nixos-unstable -f "<nixpkgs/nixos>" --arg configuration ./configuration.nix vm -c run-nixos-vm
```
**Expected behavior**

NixOS should be able to accept the missing disk and attempt to boot without it.

**Actual behavior**

NixOS crashes and fails to boot.

**Screenshots**
![prompt](https://user-images.githubusercontent.com/1365692/69654658-24887f80-1043-11ea-8049-19eaec7523e3.png)

![panic](https://user-images.githubusercontent.com/1365692/69654671-26ead980-1043-11ea-9b5a-77cdd7b1152f.png)

**Additional context**

For example, in a ZFS pool with all disks encrypted with LUKS, it's reasonable to assume ZFS will function with one disk missing. I'm thinking this should probably be an option, similar to `fileSystems."/foo".options = ["nofail"];`.

**Metadata**
Ran `nix-info -m` in the VM after commenting out LUKS device.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 20.03pre202088.e89b21504f3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/nix/store/99n1237y0lm1vn8lks0rggnp1armhdr4-a46m63g89mx10waxxp71c4yp6jwcfkd4-nixexprs.tar.xz`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:nixos/modules/system/boot/luksroot.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74281
