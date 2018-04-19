From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The result of (nixos-install && nixos-enter) lacks the /tmp directory
Date: Thu, 19 Apr 2018 07:57:19 +0000
Message-ID: <39140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39140
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a process that creates a "clean" NixOS filesystem tree for later usage. First, I create the minimal NixOS configuration files at $ROOT/etc/nixos, then I run:
```
nixos-install --no-bootloader --no-root-passwd --root "$ROOT"
nixos-enter --root "$ROOT" -- true
```
(Before 18.03, it worked without `nixos-enter`. I'm not very happy that now I need an additional step, and I'll probably create a separate issue about this. But I can understand that `nixos-install` creates a minimal installation and `nixos-enter` activates it.)

I expect to be able to chroot into the resulting filesystem tree and have a fully-working NixOS system. However, these steps don't create the `/tmp` directory, which prevents `nixos-rebuild` from working:
```
[root@nixos-seed:/]# nixos-rebuild dry-build
mktemp: failed to create directory via template ‘/tmp/nixos-rebuild.XXXXXX’: No such file or directory
```
### Steps to reproduce

Build the NixOS tree:
```
mkdir seed
mkdir -p seed/etc/nixos
cat >seed/etc/nixos/configuration.nix <<END
{ config, pkgs, ... }:
{
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/dummy";

  fileSystems."/" =
    { device = "/dev/dummy";
      fsType = "ext4";
    };
}
END
nixos-install --no-bootloader --no-root-passwd --root $(realpath seed)
nixos-enter --root $(realpath seed) -- true
```
Then try to work in it:
```
nixos-enter --root $(realpath seed) -- nixos-rebuild dry-build
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(paul): `""`
 - channels(root): `"nixos-18.03.132021.c0c5571ec1a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39140
