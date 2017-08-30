From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building images doesn't work with Nix 1.12 on NixOS
Date: Wed, 30 Aug 2017 21:37:40 +0000
Message-ID: <28768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28768
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:

1. Get a NixOS box
2. Install `nixUnstable` on it
3. Run `nix-build -j8 --cores 8 /path/to/nixpkgs/clone/nixos -A config.system.build.image --argstr configuration /path/to/configuration.nix`

Use this simple configuration.nix:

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

The build will spit out something like:

```
error: changing modification time of ‘/nix/store/1hkp2n6hz3ybf2rvkjkwrzgbjkrrakzl-update-users-groups.pl’: Operation not permitted
```

Oddly enough, this doesn't seem to affect regular Linux running `nixUnstable` on the same nixpkgs version.

cc @edolstra who might have some ideas about what's different in 1.12. I'm guessing something in the builder is trying to do something unwise with the read-only /nix/store mount but that doesn't explain why it works on 1.11, when the builds are pure (the image builder runs regularly in Hydra with `build-use-sandbox` turned on)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28768
