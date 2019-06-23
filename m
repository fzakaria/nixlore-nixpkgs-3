From: "j-piecuch" <j-piecuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Sun, 23 Jun 2019 16:10:52 +0000
Message-ID: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693
X-GitHub-Login: j-piecuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The value of an option created using `mkAliasOptionModule` throws an error when evaluated if the newly created option doesn't have any definitions, even if the target option (the one that the newly created option is an alias of) is defined.

### Steps to reproduce

test.nix:
```nix
lib:

with lib;

let

  someModule = {
    options.foo = mkOption {
      type = types.bool;
      default = true;
    };
  };

in

evalModules {
  modules =
    [ someModule
      (mkAliasOptionModule [ "bar" ] [ "foo" ])
    ];
  check = false;
}
```
Let's load it in the REPL:
```
nix-repl> :l <nixpkgs>
Added 10082 variables.

nix-repl> cfg = import ./test.nix lib

nix-repl> cfg.config.foo
true

nix-repl> cfg.config.bar
error: The option `bar' is used but not defined.
```
## Comments

Here's what I think is going on:
1. `mkAliasOptionModule` sets the `apply` attribute of the newly created option ([code](https://github.com/NixOS/nixpkgs/blob/80172aa0a6fad62d1371dee8318725573e7ac808/lib/modules.nix#L721)), so that when its value is computed, it evaluates to the value of the target option. So, in principle, evaluating `cfg.config.bar` should evaluate to **exactly** the same thing as `cfg.config.foo`.
2. This doesn't happen, because the option `bar` does not have any definitions, and the `apply` attribute of the option isn't used ([code](https://github.com/NixOS/nixpkgs/blob/80172aa0a6fad62d1371dee8318725573e7ac808/lib/modules.nix#L330)).

~~A workaround would be for `mkAliasOptionModule` to define the newly created option, but give it a very high priority number (so that its priority is very low) and a value that throws an error when evaluated.~~
The solution is to add an additional flag, `applyOptional`, that tells whether to apply the `apply` function to an optional value of the option.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.50, NixOS, 19.03.172883.1601f559e89 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kuba): `"home-manager-19.03"`
 - channels(root): `"home-manager-19.03, nixos-19.03.172883.1601f559e89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63693
