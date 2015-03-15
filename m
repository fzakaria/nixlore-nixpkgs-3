From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Sun, 15 Mar 2015 13:41:53 +0000
Message-ID: <6794.c81011712@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#issuecomment-81011712
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker , Indeed I have not tried it yet, but something like the following module will let you embed NixOS modules in something which let you enumerate a set of computer configuration as NixOps does:
```
{ lib, ... }:

with lib;

{
  options.machines = mkOption {
    type = types.attrsOf (types.submodules {
      imports = import <nixos/modules/module_list.nix>;
      options = {};
      config = {
         _module.args.system = mkDefault builtins.currentSystem;
      };
    });
    default = {};
    description = "List of NixOS configurations.";
  };
}
```
Even if this is one step in the right direction, this set of patches lacks one feature to make the `services` option an alias of the service abstraction layer, the same problem exists for the multi-instances issues.
