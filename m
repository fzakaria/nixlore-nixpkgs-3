From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Delete NIXOS_EXTRA_MODULE_PATH environment variable?
Date: Mon, 27 May 2019 12:32:55 +0000
Message-ID: <62116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62116
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Could we delete the environment variable  `NIXOS_EXTRA_MODULE_PATH`?

From the docs: https://nixos.org/nixos/manual/#sec-importing-modules

it is yet another source of implicit state with no good reason for it to be there.
You can already import modules by path using:
```
imports = [ ./my-module.nix ]
```
The original commit message that introduced this:
```
tree 233e56b7fec3f3c24b55bc322f219dec09fb0be8
parent 8bfd6af9ed0eb774035431dab663ee131941a971
author Mathijs Kwik <mathijs@bluescreen303.nl> Tue Dec 16 17:07:14 2014 +0100
committer Mathijs Kwik <mathijs@bluescreen303.nl> Tue Dec 16 19:13:15 2014 +0100

nixos: allow adding extra modules through environment

This is useful for adding extra functionality or defaults to _every_
nixos evaluation.

My use case is overriding behaviour for all nixos tests, for example
setting packageOverrides to newer versions and changing some default
dependencies/settings.

By making this accessible through an environment variable, this can now
be fully accomplished externally. No more need to fork
nixos/nixpkgs (which becomes a maintenance burden), just use the channel
instead and plug in via this envvar.

```
The usecase described in the commit message seems to be superseded by the fact
that nixos tests are now part of the `all-packages.nix` fixpoint.
```
  nixosTests = import ../../nixos/tests/all-tests.nix {
    inherit pkgs;
    system = stdenv.hostPlatform.system;
    callTest = t: t.test;
  };

```
So overriding packages for all tests should work fine, with for example `packageOverrides` or `overlays`

### Rationale

I'm slowly cleaning up `eval-config.nix` to a point that we can basically replace all its uses with `lib.evalModules` as was suggested in the comments of `eval-config.nix`
```
# !!! Please think twice before adding to this argument list!
# Ideally eval-config.nix would be an extremely thin wrapper
# around lib.evalModules, so that modular systems that have nixos configs
# as subcomponents (e.g. the container feature, or nixops if network
# expressions are ever made modular at the top level) can just use
# types.submodule instead of using eval-config.nix
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62116
