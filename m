From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 20 Feb 2020 00:25:56 +0000
Message-ID: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `nixpkgs.config`[1] option is just a plain attribute-set that is directly
passed to `<nixpkgs/pkgs/top-level/default.nix>`. This has the following
drawbacks:

* Missing override/merging capabilities: you can't use module-system features
  like `mkOverride`/`mkOrder`/`mkIf`/etc.

* Conflicting definitions don't cause an evaluation error. The merging
  is basically a `fold recursiveUpdate {} defs` which means that the
  last declaration of a value inside `nixpkgs.config` "wins".

  For example,

  ``` nix
  { pkgs, lib, ... }: {
    nixpkgs = lib.mkMerge [
      { config.allowUnfree = false; }
      { config.allowUnfree = true; }
    ];
    environment.systemPackages = [
      pkgs.spotify /* an unfree package */
    ];
  }
  ```
  would evaluate.

Another attempt to use the module-system for nixpkgs-config stalled
after a long discussion[2].

This change aims to be minimally-invasive by applying the filters from
`<nixpkgs/lib/modules.nix>` onto the attribute-set without constraining
the attributes with a predefined option structure (or in other words:
you don't need to change anything in the module-system to add a new
nixpkgs-config value).

This is done by replacing the old `configType` with a new option-type
that emulates the merging behavior of the module-system:

* All values are merged together into a single attr-set to ensure that
  all values that are defined in any included module are taken into
  account.

* Each sub-attribute that is an attr-set and has a `_type`-field (which
  defines which `mk*`-filter was used for the declaration) will be
  passed through priority/discharge/ordering filters to resolve all
  `mk*` statements in `nixpkgs.config`.

* The result will be merged together to ensure that no conflicting
  definitions exist while sequential values will be merged together.

Due to the validation mechanisms from the module-system, the following
case will break with an evaluation error now:

* When declaring values of different types to a single nixpkgs-config
  option, the eval will fail now (rather than silently replacing the
  values in `lib.recursiveUpdate`):

  For example,

  ``` nix
  { lib, ... }: {
    nixpkgs = lib.mkMerge [
      { config.chromium.enableWidevine = true; }
      { config.chromium = 23; }
    ];
  }
  ```
  will break with the following error:

  ```
  Cannot merge definitions of `nixpkgs.config.chromium' given in `<unknown-file>' and `<unknown-file>'.
  ```
  (Please note that there might be some more edge-cases I'm just missing
  while writing the commit-message).

Additionally the following issues aren't fixed yet:

* There's no support for anything like `types.separatedString`. As
  string-concatenation during merge-phase may be harmful[3] (and there's no
  way to differentiate a separatedString from a "normal" str without
  using `<nixpkgs/lib/types.nix>`), evaluations like this will always
  fail for now:

  ``` nix
  { lib, ... }: {
    nixpkgs = lib.mkMerge [
      { config.random = ''
          foo
        '';
      }
      { config.random = ''
          bar
        '';
      }
    ];
  }
  ```
  ```
  The unique option `nixpkgs.config.random' is defined multiple times, in:
   - <unknown-file>
   - <unknown-file>.
  ```
  Please note that the only reason why this yields `<unknown-file>` is
  because the values were defined in a `mkMerge`. Since `loc` is passed
  properly to the error-handler, the actual file where a value is
  declared would be shown if the options were defined in different
  files.

* Expressions inside a `mkMerge` aren't evaluated yet. For instance, in
  the following expression not all `mk*` would be resolved properly:

  ``` nix
  { lib, ... }: {
    nixpkgs.config = {
      chromium = lib.mkMerge [
        { randomValue = mkIf true "something"; }
      ];
    };
  }
  ```
  ```
  { chromium = { randomValue = { _type = "if"; condition = true; content = "something"; }; }; }
  ```
  Please note that this only applies to ordering & conditionals, overrides
  inside a `mkMerge` are resolved without any problems.

[1] https://nixos.org/nixpkgs/manual/#idm140737322665904
[2] https://github.com/NixOS/nixpkgs/pull/56227
[3] https://github.com/NixOS/nixpkgs/commit/03391cd336b128a1639c648baf0f6c1a1271e0d2

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80582
base-commit: 8cf9a89a34f799542bab19e0993109523e3b41ed
