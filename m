From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] programs.zsh.ohMyZsh: add `cacheDir` option
Date: Thu, 28 Dec 2017 22:33:16 +0000
Message-ID: <33150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33150
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default cache directory set by oh-my-zsh is $ohMyZsh/cache which
lives in the Nix store in our case. This causes issues with several
completion plugins provided by oh-my-zsh:
```
λ ma27 [~] → systemctl show <TAB>
_store_cache:46: read-only file system: /nix/store/xgc17vs8as4m793kb6ss89a3d4pz7x9d-oh-my-zsh-2017-09-24/share/oh-my-zsh/cache/SYS_ALL_UNITS
_store_cache:46: read-only file system: /nix/store/xgc17vs8as4m793kb6ss89a3d4pz7x9d-oh-my-zsh-2017-09-24/share/oh-my-zsh/cache/SYS_REALLY_ALL_UNITS
```
The entire change can be tested using a VM declaration like this:
``` nix
{
  ohmyzsh = {
    users.extraUsers.vm = {
      password = "vm";
      isNormalUser = true;
    };
    programs.zsh.enable = true;
    programs.zsh.ohMyZsh.enable = true;
    programs.zsh.ohMyZsh.theme = "lambda";
    programs.zsh.ohMyZsh.cacheDir = "$HOME/.cache/ohMyZsh";
  };
}
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33150
base-commit: e9886dde9b2d69840ca10fadf444bd3ad2d3d281
