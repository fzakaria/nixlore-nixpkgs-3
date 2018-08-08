From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Wed, 08 Aug 2018 13:14:37 +0000
Message-ID: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fixes #33219

All new [ZSH](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/zsh/zsh.nix#L106) and [Bash](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/bash.nix#L188) shells source [`system.build.setEnvironment`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/shells-environment.nix#L165) if it's not already done by a parent shell of the same type.

For instance, if ZSH is the default shell, launching a Bash shell will reset any modifications to `PATH`.

One unfortunate effect of this behavior is `nix run` launching a bash shell with an incorrect `PATH` when run from ZSH in eg. the console or SSH (for some reason `nix-shell` isn't affected by this).

The broken `nix run` behavior is a blocker for #44497, as the environment is set up using a login shell of the users choice, ie. `/etc/profile` isn't sourced if using ZSH. In graphical sessions this was normally protected against by always [sourcing `/etc/profile`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L37)

cc @oxij as you've written a large part of the shell environment setup

###### Things done

This adds a shared exported guard, `__NIXOS_SET_ENVIRONMENT_DONE`, that prevents
interactive non-login child shells of any type sourcing `system.build.setEnvironment` if
it's already done.

Login shells on the other will always reset the basic environment.

I tried using `shopt -q login_shell` to get the bash code to be more similar to ZSH, but that broke `nixos.tests.login`. Not that happy with the resulting flow of code in `bash.nix`, so if someone knows a more portable way to check for a login shell, that would be preferable I think.

I've done some basic testing using both ZSH and Bash as default shells in a VM. Also tested `nixos.tests.login` and `nixos.tests.env`.

I haven't looked Fish, but the guard should be set, so launching Bash from fish should work as expected.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44720
base-commit: eacaaa2161dfdb2bb022633da2cc771aa8f76cad
