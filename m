From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad permissions on /tmp in disk images we build
Date: Wed, 09 Aug 2017 02:49:39 +0000
Message-ID: <28055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28055
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say I build an image on master (b48ffa332bb9814a04a766072f25e08c3f5abe44) with the following configuration:

```nix
{ pkgs, lib, modulesPath, config, ... }:

{
  imports = [ "${modulesPath}/profiles/minimal.nix" ];
  environment.systemPackages = lib.mkForce [];

  fileSystems."/" = {
    device     = "/dev/disk/by-label/nixos";
    autoResize = true;
  };

  boot.loader.grub.device = "/dev/sda";

  system.build.image = import "${pkgs.path}/nixos/lib/make-disk-image.nix" {
    name = "test";
    inherit pkgs lib config;
    partitioned = true;
    diskSize = 1024;   
  };
}
```

And build it as follows:

```
$ nix-build $PATH_TO_NIXPKGS/nixos -A config.system.build.image --argstr configuration $PWD/configuration.nix
```

The `/tmp` on that image will have permissions as follows:

```
drwxr-xr-t  3 root root  4096 Aug  9 02:27 tmp
```

(instead of 0777)

This may well be my fault from all the image reshuffling stuff I did. I'll look into it and fix before 17.09, unless someone else gets to it before I do.

Might also be related to https://github.com/NixOS/nixpkgs/issues/22413

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28055
