From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't get module's options to be type-checked
Date: Fri, 05 Aug 2016 13:36:55 +0000
Message-ID: <17536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17536
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
## Issue description

I'm trying to create a module that exposes some options.

I want to add some checks to an option that can contains a list of ints, but the `check` function doesn't seem to be called when building my configuration.
### Steps to reproduce

_/etc/nixos/configuration.nix_:

``` nix
# ...
{
  imports =
      [ # Include the results of the hardware scan.
        ./hardware-configuration.nix
        ./test-definition.nix
      ];
  # ...
}
```

_/etc/nixos/test-definition.nix_:

``` nix
{ config, lib, pkgs, ... }:

{
  imports = [
    ./test.nix # This is where I provide values for the option defined in this file
  ];

  options = with lib; {
    test.someOption = mkOption {
      type = with types; addCheck (types.listOf types.int) (x: builtins.trace "should fail" false);
      #                                                     ^ This check should always fail
    };
  };

  config = lib.mkIf config.test.someOption {
    # Whatever
  };
}
```

_/etc/nixos/test.nix_:

``` nix
{
  test.someOption = "string";
}

```

When running `nixos-rebuild build --show-trace`, I don't get any error.
Even without the `types.addCheck` in the definition, no error whereas I provide a string value instead of an int.

Also, the trace doesn't appear, which means my check function is never called.

Any idea?
Am I doing something wrong?
## Technical details
- System: `16.03.1171.9cb194c (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.03.1171.9cb194c"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17536
