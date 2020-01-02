From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Thu, 02 Jan 2020 08:50:07 +0000
Message-ID: <75031.c570147195@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-570147195
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes that does work, confirmed with this:
```nix
{ lib, ... }: {

  options.test = lib.mkOption {
    type = lib.types.submoduleWith {
      modules = [{
        options.foo = lib.mkOption {};
      }];
    };
  };

  config = {
    test.options.bar = lib.mkOption {};

    documentation.nixos.includeAllModules = true;

    boot.loader.grub.device = "nodev";
    fileSystems."/".device = "test";
  };
}
```
```bash
$ cat $(nix-build nixos --arg configuration ./config.nix -A config.system.build.manual.optionsJSON)/share/doc/nixos/options.json | grep test.bar
```
But yeah the fact that modules defined in the `config` section can be overridden with priorities doesn't seem very good for this, so I think what I suggested [earlier](https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-568310086) to hide the docs is still preferable, feels cleaner too. I can add a small mention in the docs saying "Note that only the options defined in the `modules` argument will be included in rendered documentation" though.
