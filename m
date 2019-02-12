From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] neovim: add standalone module to configure it
Date: Tue, 12 Feb 2019 11:21:48 +0000
Message-ID: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a module to typecheck parameters passed to build the wrapper.
It allows to generate

It adds the possibility to configure the haskell provider.
It adds a knob to disable generation of the neovim remote plugin manisfest.

Using `-u` to load the generated config breaks vim expectations about setting $MYVIMRC,
detecting and autoloading .nvimrc / .vimrc.
This PR changes the behavior (not backwards compatible) to fix this.
The configuration is not fully declarative anymore as it will also attempt to load the user configuration.
see here for more details https://github.com/NixOS/nixpkgs/issues/55376.

###### Motivation for this change
I've seen in meetups people having a hard time installing vim because the `configure` setting is so confusing. Using the module system makes errors more explicit, it adds some documentation. It will also make it easier to generate custom vimrc in nix-shell or in home-manager. Right now,  I use tricks in my shell.nix to change the g:python3_host_prog via .nvimrc to tell neovim linters to use this project configuration. With this PR, it gets easier to just configure a new neovim wrapper for each project.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55635
base-commit: 943239b3875efadcd930d580931fd68771d1c1ef
