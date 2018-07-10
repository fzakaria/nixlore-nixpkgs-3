From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Tue, 10 Jul 2018 14:10:21 +0000
Message-ID: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For third-party scripts `oh-my-zsh` provides `ZSH_THEME`. However this can be set to only one directory. However the module should be able to support multiple third-party scripts packaged as derivations using nix's composability features (namely `buildEnv`).

Now a config like this is possible:
``` nix
{ pkgs, ... }:
{
  programs.zsh.enable = true;
  programs.zsh.ohMyZsh = {
    enable = true;
    customPkgs = [
      pkgs.lambda-mod-zsh-theme
      pkgs.nix-zsh-completions
    ];
    theme = "lambda-mod";
    plugins = [ "nix" ];
  };
}
```
The support for `ohMyZsh.custom` has been retained as it's possible that `ZSH_CUSTOM` should point to a personal directory (e.g. a scripts dir in `$HOME`). An assertion ensures that no collisions between these features happens.

The commits are structured like this:

* modify `nix-zsh-completions` package (add hooks, cleanup meta, add plugin script, allow (optionally) an oh-my-zsh like structure (with `themes/`,`plugins/` etc rather than `share/zsh`)
* improve `lambda-mod-zsh-theme` (only usable with `oh-my-zsh`, drops usage of `$out/share`, instead `$out/themes` is used)
* relevant updates to the modules

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43282
base-commit: 47b3cdf9be5c6a07dd233cdf1b592360f730caae
