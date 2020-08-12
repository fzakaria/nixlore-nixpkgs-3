From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 12 Aug 2020 18:29:33 +0000
Message-ID: <82743.c673038553@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-673038553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth With https://github.com/NixOS/nixpkgs/pull/82743/commits/2d45a62899d47c109a0b8ce4ca9d33265b8a1a37 the freeform type is shown as the submodules type. E.g. with a config like
```nix
{ lib, ... }: {
  options.fofofofo = lib.mkOption {
    type = lib.types.submodule {
      freeformType = lib.types.attrsOf lib.types.str;
      options.babababa = lib.mkOption {};
    };
  };
  config = {
    documentation.nixos.includeAllModules = true;
    fileSystems."/".device = "ntest";
    boot.loader.grub.device = "nodev";
  };
}
```
Building with `nix-build '<nixpkgs/nixos>' --arg configuration ./config.nix -A config.system.build.manual.manualHTML` gives

![2020-08-12_20-27](https://user-images.githubusercontent.com/20525370/90053100-4eb9c480-dcda-11ea-9a8e-5893c6c7d86f.png)
