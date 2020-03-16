From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Freeform modules
Date: Mon, 16 Mar 2020 19:03:41 +0000
Message-ID: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This implement freeform modules, which are like a combination between `types.submodule` and `types.attrsOf`: The options declared with the submodule are type-checked, while the others are combined using a freeform type. This has been a desired feature in multiple occasions now:
- This will simplify NixOS/rfcs#42 drastically, making the process of declaring options corresponding to `settings` values very conventional.
- Type checking for nixpkgs' `config` argument, as previously attempted in https://github.com/NixOS/nixpkgs/pull/57123 and https://github.com/NixOS/nixpkgs/pull/80582, will now be possible in a sane way.

How it looks like (updated for latest version) (evaluate with `nix-instantiate --eval --strict example.nix -A config`)
```nix
with import ./lib; evalModules {
  modules = [{
    options.settings = mkOption {
      default = {};
      type = with types; submodule {
        # All values that don't have an associated option have to be of this type
        freeformType = attrsOf int;

        options.port = mkOption {
          type = port;
          default = 80;
          description = "The port to use.";
        };
      };
    };

    # Works, even though foo isn't declared as an option
    config.settings.foo = 10;

    # error: The option value `settings.port' in `example.nix' is not of type
    # `16 bit unsigned integer; between 0 and 65535 (both inclusive)'.
    #config.settings.port = "not-a-port";

    ## Overrides default value
    config.settings.port = 8080;
  }];
}

```

Ping @roberth @Ma27 @rycee @Profpatsch @oxij

###### TODO

- [x] Write tests
- [x] Potentially separate orthogonal changes into a separate PR
- [x] Write docs
- [x] Check how this affects performance -> The current implementation is slower than it could be when many freeform values are defined, but since the number of them per module evaluation is expected to be rather low, I'll leave it at this for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82743
base-commit: e092abb55ca99226b01fe508fce80c234a9c7a14
