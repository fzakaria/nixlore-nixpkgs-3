From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Wed, 07 Sep 2016 01:14:11 +0000
Message-ID: <18380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds type merging for `enum`, `nullOr` and `listOf` types.

It allow to extend type definitions for `enum`, `nullOr enum` and `listOf enum` options over multiple modules files in a decentralized manner.

Idea come from https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-239925597.
#### Example use case: Input methods

This functionality can be used extend sum types defining a choice without changing the base module.

There can be only one input method enabled system-wide, so the enabled input method option is declared as an `enum` in the central input method module (`default.nix`).
Every input method has its own set of options and config and so is managed in its own module file.

Currently, options declarations are closed so the declaration in `default.nix` must contains all the possible choices:

_default.nix_
```
  enabled = mkOption {
    type    = types.nullOr (types.enum [ "ibus" "fcitx" "nabi" "uim" ]);
    default = null;
    ...
  };
```
That means that any addition or removal of input methods result in a change in the `enabled` declaration in `default.nix`.

With type merging, it is possible to make `enabled` a placeholder in the main module:

_default.nix_:
```
  enabled = mkOption {
    type    = types.nullOr (types.enum [ ]);
    default = null;
    ...
  };
```
And to extend it in other input methods modules files:

_ibus.nix_:
```
  enabled = mkOption {
    type = types.nullOr (types.enum [ "ibus" ]);
  };
```
As a result, option declaration is decentralized and modularity improved.
#### Manual

In the manual, all the files that extends or declare the type are listed in `Declared by:`, sample output:
```
i18n.inputMethod.enabled

    Select the enabled input method. Input methods is a software to input symbols that are not available on standard input devices. Input methods are specially used to input Chinese, Japanese and Korean characters.

    Type: null or one of "uim", "nabi", "ibus", "fcitx"

    Default: null

    Example: "fcitx"

    Declared by:
    <nixpkgs/nixos/modules/i18n/input-method/uim.nix>
    <nixpkgs/nixos/modules/i18n/input-method/nabi.nix>
    <nixpkgs/nixos/modules/i18n/input-method/ibus.nix>
    <nixpkgs/nixos/modules/i18n/input-method/fcitx.nix>
    <nixpkgs/nixos/modules/i18n/input-method/default.nix> 
```
---

This functionality is useful for any case where modular sum types options could make sense (display managers, window managers, desktop managers modules, ...)

cc @nbp
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18380
base-commit: 1fe1cdecb24de63be577a2df538da03bbe96cd1d
