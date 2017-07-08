From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Jenkinsfile-vim-syntax: init
Date: Sat, 08 Jul 2017 01:26:32 +0000
Message-ID: <27232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27232
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To edit `Jenkinsfiles` I need a plugin which supports syntax highlighting for such files.

I checked the configuration using the following nix expression:
```nix
# vimtest.nix
with import <nixpkgs>{};

pkgs.vim_configurable.customize {
  name = "vimtest";
  vimrcConfig.vam.pluginDictionaries = [
    { name = "Jenkinsfile-vim-syntax"; }
  ];
}
```
I tested the configuration using the following command:
```
NIX_PATH=nixpkgs=$HOME/Projects/nixpkgs/ nix-build vimtest.nix
```
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27232
base-commit: 466e7e23c6f71ebed7050802d377102002fc2a0d
