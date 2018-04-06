From: "giraffito" <giraffito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Fri, 06 Apr 2018 23:43:45 +0000
Message-ID: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535
X-GitHub-Login: giraffito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the default upstream and causes differences in behavior for users compared to other distros.

The commit introducing this default was the one introducing support for zsh, without any justification at the time.

In addition to having surprising effects on user configurations, the prompt is currently buggy and can hide command output: https://github.com/NixOS/nixpkgs/issues/30121

###### Motivation for this change

Other distros do not change the default zsh prompt theme, and it changes the behavior of any user configuration that does not explicitly override all settings set in the 'walters' theme. In addition, the current prompt theme is buggy and hides the last line of output from commands that do not terminate their output with a newline.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38535
base-commit: e1da086e75b9c4d6676e61b60f730e82d6f3416b
