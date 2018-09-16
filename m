From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vim-tsx: init at 2017-03-16
Date: Sun, 16 Sep 2018 05:39:13 +0000
Message-ID: <46728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46728
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add a plugin for vim that does highlighting for typescript jsx.

example usage:
```nix
let
  myVim = pkgs.vim_configurable.customize {                                   
    name = "vim";                                                      
    vimrcConfig.vam.pluginDictionaries = [                                           
      { name = "vim-tsx"; }
    ];
  };
in
...
```
Then you can view a tsx file.  [This is an example file](https://raw.githubusercontent.com/Lemoncode/react-typescript-samples/master/06%20AJAX%20Call/src/router.tsx) you could download to test.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46728
base-commit: 42f486703d09168dc907442eafb3ac8c2c818e65
