From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages are not overridable when used in a module
Date: Mon, 02 Apr 2018 16:40:21 +0000
Message-ID: <38345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems like `pkgs.linuxPackages` are not overridable if a package is used in a module. I hit this when trying to patch TRIM support into ZFS.

### Steps to reproduce
```
{ config, pkgs, lib, ... }: {
  nixpkgs.overlays = [ (self: super: {

    linuxPackages = super.linuxPackages // {
      zfsUnstable = (super.linuxPackages.callPackage <nixpkgs/pkgs/os-specific/linux/zfs> {}).zfsUnstable.overrideAttrs(o: {
        name = "zfs-trim-kernel";
        src = pkgs.fetchFromGitHub {
          owner = "dweeezil";
          repo = "zfs";
          rev = "ntrim2-next";
          sha256 = "0ngjrq9hyhj5whxqvmqbj9ni0icqxgd72hv1a097m96xl6r796nd";
        };
        patches = [
          (pkgs.fetchpatch {
            name = "ntrim2-patch";
            url = "https://github.com/dweeezil/zfs/compare/ntrim2-next...schuppentier:nixos-zfs.patch";
            sha256 = "0fw7skw6gsx9girxvc0c4aqibgnwakbf9r6gyvc0ccnm8z9w1pqb";
          })
        ];
      });
    };
  }) ];
}
```
This works (not using the module):
```
boot.extraModulePackages = [ pkgs.linuxPackages.zfsUnstable ];
```
This does not work (using the zfs module):
```
boot.supportedFilesystems = [ "zfs" ];
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03pre131587.b6ddb9913f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(janne): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38345
