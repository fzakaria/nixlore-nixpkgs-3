From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sat, 28 Mar 2020 22:57:29 +0000
Message-ID: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Some packages don't bundle shell completions as files in their source tree but instead synthesize them by invoking the built tool with specific flags. This enhances the `installShellCompletion` command such that it can install these completions without having to pipe them to a file first. To do this, it now supports a named pipe as a path, such as produced by `<(cmd)`. It also now has a convenience flag to synthesize the name for all files based on the shell.

Examples:
```sh
installShellCompletion --cmd foobar \
  --bash <($out/bin/foobar --bash-completion) \
  --fish <($out/bin/foobar --fish-completion) \
  --zsh <($out/bin/foobar --zsh-completion)
```
Fixes #83284

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested one package that uses `installShellCompletion` (`ffsend`) and it produced the same output. I also manually tested all of the new functionality, including error cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83630
base-commit: 506a936e5f22786158e2a50408c697c050bc61ed
