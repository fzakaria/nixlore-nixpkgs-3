From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Sun, 15 Mar 2020 23:38:20 +0000
Message-ID: <80582.c599281648@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#issuecomment-599281648
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did another run for this, and I seem to have a nicely working prototype now! The work is in https://github.com/Infinisil/nixpkgs/tree/partially-typed-v2, and here's an example of how it looks:
```nix
let
  lib = import ./lib;
  inherit (lib) types;
in

lib.evalModules {
  modules = [
    ({ lib, config, ... }: {
      options.services.foo = {
        enable = lib.mkEnableOption "service";

        settings = lib.mkOption {
          type = with types; submoduleWith {
            unstructuredOption = lib.mkOption {
              type = oneOf [ str int ];
            };
            modules = [{
              options.port = lib.mkOption {
                type = types.int;
              };
            }];
          };
          default = {};
        };
      };

      options.result = lib.mkOption {
        type = types.str;
        default = "";
      };

      config = lib.mkIf config.services.foo.enable {

        services.foo.settings.bar = lib.mkDefault "bar";

        result = lib.concatStringsSep "\n" (lib.mapAttrsToList (name: value: "${name} = ${toString value}") config.services.foo.settings);

      };
    })
    {
      services.foo = {
        enable = true;
        settings.port = 80;
        # This throws an error that port isn't of type int
        # settings.port = "80";
        settings.some-value = "value";
        settings.bar = lib.mkForce 10;
      };
    }
  ];
}
```

This now works directly through the module system: Instead of it only trying to evaluate declared options, it now also looks at all definitions without a declaration (if `unstructuredOption != null`) and pretends they have a single declaration of the option `unstructuredOption`. The semantics for recursive types I haven't figured out properly yet, but overall it seems to work really well, even with more complicated scenarios of options depending on others.
