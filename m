From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] types: added someOf
Date: Fri, 22 Jan 2016 06:56:17 +0000
Message-ID: <12534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12534
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please review this PR in detail before merging as it add functionality to lib/types.

---
# Detail

Adds a `someOf` type that work like a `listOf` but with a restriction on valid values.

example: `types.someOf types.str ["a" "b"]` will throw an error if the list passed is not `["a"]` or `["b"]` or `["a" "b"]`.
# Motivation

When implementing  a plugin system in a Nix module like:

``` nix
i18n.inputMethod.fcitx = {
      engines = mkOption {
        type    = with types; listOf package;
        default = [];
        example = literalExample "with pkgs.fcitx-engines; [ fcitx-mozc fcitx-hangul ]";
        description = ''
          Enabled Fcitx engines.
          Available engines can be found by running `nix-env "&lt;nixpkgs&gt;" . -qaP -A fcitx-engines`.
        '';
      };
};
```

The user can set `i18n.inputMethod.fcitx.plugins = [ pkgs.firefox ]` without triggering an error.

Instead, if the module is defined with `types.someOf`:

``` nix
i18n.inputMethod.fcitx = {
      engines = mkOption {
        type    = types.someOf types.package  (with pkgs.fcitx-engines; [ mozc hangul ]);
        default = [];
        example = literalExample "with pkgs.fcitx-engines; [ fcitx-mozc fcitx-hangul ]";
        description = ''
          Enabled Fcitx engines.
          Available engines can be found by running `nix-env "&lt;nixpkgs&gt;" . -qaP -A fcitx-engines`.
        '';
      };
};
```

And if the user set `i18n.inputMethod.fcitx.plugins = [ pkgs.firefox ]`, `nixos-rebuild` will trigger an error:

```
$ nixos-rebuild switch
building Nix...
building the system configuration...
trace: Invalid value(s) [/nix/store/npx2a5c2iqyffypq4k97dyqw7gbnjgs5-firefox-43.0.4].
Should be some of [/nix/store/1kvv18insxwhbfkasdywj42hl9km6pc0-fcitx-mozc-2.17.2313.102 /nix/store/a643p1qixdf96n7s2872n381j8x31jqr-fcitx-hangul-0.3.0].

error: The option value `i18n.inputMethod.fcitx.engines' in `/etc/nixos/software.nix' is not a list of derivations.
```
# Possible improvements
- In case of `types.package` the error message get a little cryptic as the attribute names are converted to a store path, this should be improved if possible.
- the `someOf` restriction could be automatically used in the example
- The last line of the error "error: The option value `i18n.inputMethod.fcitx.engines' in`/etc/nixos/software.nix' is not a list of derivations." is misleading and should be changed as "error: The option value `i18n.inputMethod.fcitx.engines' in`/etc/nixos/software.nix' is not a list of **valid** derivations." if possible.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12534
base-commit: bf605c16bf0e96df9e75f23963ae1a15f19cd40b
