From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redmine: add selectable plugin support at the cost of reproducibility. (FYI only, NOT for merging)
Date: Sun, 07 Oct 2018 17:02:15 +0000
Message-ID: <48012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48012
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Installing Redmine with plugins. However I don't think it's reasonably doable to let the users select the wanted plugins and still ensuring reproducibility by fixing a `gemset.nix`, that would amount to roughly `2^|plugins|` `gemset.nix` files.
I'm just sharing this attempt as an experiment that should not be merged, but might inspire others who know Nix better than I do. In the end, I myself am not sure to need Redmine, and the configuration of the main plugin I wanted is too difficult: I was unable to understand why `redmine_git_hosting` was sometimes issuing a working SSH connection to the `gitolite` user, and sometimes not (acting like there were a need to accept the server's key by having its connection postponed by `sshd`). So I'll stick to simple Gitolite and maybe Discourse. Anyway, hope this helps.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48012
base-commit: 938a0ddf4a05137907ac019a793c26a29b13a1b9
