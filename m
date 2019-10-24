From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.vader-vim: init at 2019-05-18
Date: Thu, 24 Oct 2019 05:44:55 +0000
Message-ID: <71891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71891
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vader is a test framework for testing other vim plugins.
27 of the plugins in vim-plugin-names use Vader for their tests.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested this by running the `seoul256` tests like this:
```
git clone https://github.com/junegunn/seoul256.vim.git
$(nix-build -I nixpkgs="$HOME/devel/nixpkgs" -E 'with import <nixpkgs> {}; vim_configurable.customize { name = "vim-with-vader"; vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; { start = [ vader-vim seoul256-vim ]; }; }')/bin/vim-with-vader seoul256.vim/test/seoul256.vader
```
and then running the vim command `:Vader`.  Result:

![vader-seoul256](https://user-images.githubusercontent.com/1118859/67456521-e59b8000-f5e5-11e9-9ed4-db6eee40fe0a.png)

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71891
base-commit: 8b0beaedd2efe8207c9bb28b5fab20c176a6d8e3
