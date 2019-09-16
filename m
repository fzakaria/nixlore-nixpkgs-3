From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/39] Flake support
Date: Mon, 16 Sep 2019 13:11:11 +0000
Message-ID: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR:

* Adds a `flake.nix` file to Nixpkgs, making Nixpkgs usable from other flakes.
* Adds flake support to `nixos-rebuild`, enabling hermetic NixOS builds.
* Adds flake support to `nixos-container`.

A typical NixOS system configuration flake looks like this:
```nix
{
  edition = 201909;

  outputs = { self, nixpkgs, dwarffs, hydra }: rec {

    nixosConfigurations.my-server = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules =
        [ dwarffs.nixosModules.dwarffs
          nixpkgs.nixosModules.notDetected
          hydra.nixosModules.hydra
          { system.configurationRevision = self.rev;
            /* typical configuration.nix stuff follows */
          }
        ];
    };

  };
}
```
which can be installed by doing
```
# nixos-rebuild switch --flake /path/to/flake --config my-server
```
(`--config` defaults to the host name so it can usually be omitted).

The option `system.configurationRevision` tracks the revision of the top-level flake. This allows the entire configuration to be reproduced reliably. In a running system, it can be queried using `nixos-version`:
```sh
$ nixos-version --json | jq -r .configurationRevision
2c475bc41c13e7a9ae5c16b6c10d8d328cd07ee7
```
Note: `NIX_PATH` is unavailable in flake-based builds. In particular this means that
```nix
imports = [ <nixpkgs/nixos/modules/installer/scan/not-detected.nix> ];
```
in `hardware-configuration.nix` no longer works. Instead you have to use
```nix
modules = [ nixpkgs.nixosModules.notDetected ];
```
`nixos-container` also supports flakes. For example, the following command creates [a container that serves the NixOS homepage](https://github.com/NixOS/nixos-homepage/blob/506001aa51806aac4f3680e61d9c9bee3466ef81/flake.nix#L97-L111):
```
$ nixos-container create homepage --flake nixos-homepage 
$ nixos-container start homepage 
$ curl http://$(nixos-container show-ip homepage)
```
TODO: add flake support to `nixos-install`, add tests.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68897
base-commit: f498ceb6f2b755bafbf8d078243f4ab209224cc6
