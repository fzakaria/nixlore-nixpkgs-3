From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/options: Only recurse into visible sub options
Date: Thu, 19 Mar 2020 00:21:41 +0000
Message-ID: <82897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82897
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/issues/82862, which was introduced with https://github.com/NixOS/nixpkgs/pull/78135

Confirmed this works with a `config.nix` like this:
```nix
{ pkgs, config, lib, ... }: with lib;
{

  imports = [
    (lib.mkRenamedOptionModule [ "oldoldoldold" ] [ "newnewnewnew" ])
  ];

  options.newnewnewnew = lib.mkOption {
    type = types.attrsOf (types.submodule {
      options.subsubsubsub = lib.mkOption {
        type = types.str;
        default = "test";
        description = "hello";
      };
    });
    default = {};
    description = "bar";
  };

  config.documentation.nixos.includeAllModules = true;

  config.boot.loader.grub.device = "nodev";
  config.fileSystems."/".device = "test";
}
```
Then building the manual and opening it:
```
$ nix-build nixos --arg configuration ./config.nix -A config.system.build.manual.manualHTML
$ xdg-open result/share/doc/nixos/options.html
```
And then searching for the string `subsubsubsub`. Before this PR it would occur once under `oldoldoldold.<name>.subsubsubsub` and once under `newnewnewnew.<name>.subsubsubsub`, but only the latter of which is present after this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82897
base-commit: a36056d068770432a5203ba86e1a3accdc71aa76
