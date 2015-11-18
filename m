From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Wed, 18 Nov 2015 08:13:25 +0000
Message-ID: <8932.c157640495@nixpkgs.nixlore.dev>
In-Reply-To: <8932@nixpkgs.nixlore.dev>
References: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932#issuecomment-157640495
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, #11106 should solve this problem without the need of adding extra arguments to modules, by importing the configuration with `nixos.extraModules` option.  The idea then would be that you define the paths as options in one special module that you include everywhere, and then do the following:
```
{ config, lib, ... }:

with lib;
{
  options = {
    customImports.hydra_path = mkOption { default = "/root/src/localrepos/hydra"; };
    …
  };

  config = {
    nixos.path = <nixos>;
    nixos.extraModules = with config.customImports; [ hydra_path rg_path wizytests_path kodiOffPath ];
  };
}
```
This module will basically re-evaluate NixOS with the additional extra modules as-if they were dynamic-imports.
